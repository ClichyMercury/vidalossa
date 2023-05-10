import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:vidalossa/coponents/alertDialog.dart';
import 'package:vidalossa/coponents/loader.dart';

import '../../../../../coponents/elevatedButton.dart';
import '../../../../../data/databaseManager.dart';
import '../../../../../utils/custum_theme.dart';

class adressForm extends StatefulWidget {
  @override
  _adressFormState createState() => _adressFormState();
}

class _adressFormState extends State<adressForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _villeController = TextEditingController();
  final TextEditingController _distrctController = TextEditingController();
  final TextEditingController _quartierController = TextEditingController();
  final TextEditingController _moreInfosController = TextEditingController();
  bool _isLoading = false;
  final user = FirebaseAuth.instance.currentUser;

  List _userAddress = [];

  @override
  void initState() {
    super.initState();
    fecthdatabaseList();
  }

  fecthdatabaseList() async {
    dynamic resultant = await databaseManager().getUserAddress();

    if (resultant == null) {
      print("Unable to retrive");
    } else {
      setState(() {
        _userAddress = resultant;
      });
    }
  }

  @override
  void dispose() {
    _villeController.dispose();
    _distrctController.dispose();
    _quartierController.dispose();
    _moreInfosController.dispose();
    super.dispose();
  }

  void _saveSettings() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });
      await Firebase.initializeApp();

      CollectionReference users =
          FirebaseFirestore.instance.collection('userAddress');

      String userId = user!.uid;

      await users.doc(userId).set({
        'ville': _villeController.text,
        'district': _distrctController.text,
        'quartier': _quartierController.text,
        'plus_d_infos': _moreInfosController.text,
      });

      showAlertDialog(context,
          title: "Address saved !",
          content: "Address saved succefully",
          defaultActionText: "Done");
    }
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustumTheme.BgightTeal,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: FutureBuilder<DocumentSnapshot>(
              future: FirebaseFirestore.instance
                  .collection('userAddress')
                  .doc(user!.uid)
                  .get(),
              builder: (BuildContext context,
                  AsyncSnapshot<DocumentSnapshot> snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: Loader());
                } else {
                  if (!snapshot.data!.exists) {
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Text(
                            "Add Address",
                            style: TextStyle(color: Colors.black, fontSize: 35),
                          ),
                        ),
                        SizedBox(height: 25),
                        TextFormField(
                          keyboardType: TextInputType.text,
                          textInputAction: TextInputAction.next,
                          autocorrect: false,
                          textAlignVertical: TextAlignVertical.center,
                          textAlign: TextAlign.start,
                          obscureText: false,
                          controller: _distrctController,
                          decoration: InputDecoration(
                            floatingLabelBehavior: FloatingLabelBehavior.auto,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0)),
                            hintTextDirection: TextDirection.ltr,
                            labelText: 'District',
                          ),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Enter your District please. !!';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 10),
                        TextFormField(
                          keyboardType: TextInputType.text,
                          textInputAction: TextInputAction.done,
                          autocorrect: false,
                          textAlignVertical: TextAlignVertical.center,
                          textAlign: TextAlign.start,
                          obscureText: false,
                          controller: _villeController,
                          decoration: InputDecoration(
                            labelText: 'City',
                            floatingLabelBehavior: FloatingLabelBehavior.auto,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0)),
                            hintTextDirection: TextDirection.ltr,
                          ),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Enter your City please. !!';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 10),
                        TextFormField(
                          keyboardType: TextInputType.text,
                          textInputAction: TextInputAction.done,
                          autocorrect: false,
                          textAlignVertical: TextAlignVertical.center,
                          textAlign: TextAlign.start,
                          obscureText: false,
                          controller: _quartierController,
                          decoration: InputDecoration(
                            labelText: 'Street',
                            floatingLabelBehavior: FloatingLabelBehavior.auto,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0)),
                            hintTextDirection: TextDirection.ltr,
                          ),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Enter your Street please. !!';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 10),
                        TextFormField(
                          maxLines: 3,
                          keyboardType: TextInputType.text,
                          textInputAction: TextInputAction.done,
                          autocorrect: false,
                          textAlignVertical: TextAlignVertical.center,
                          textAlign: TextAlign.start,
                          obscureText: false,
                          controller: _moreInfosController,
                          decoration: InputDecoration(
                            labelText: 'More precision',
                            floatingLabelBehavior: FloatingLabelBehavior.auto,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0)),
                            hintTextDirection: TextDirection.ltr,
                          ),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Enter more precision yo acces to your adress !!';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 15),
                        Mainbutton(
                          onTap: _saveSettings,
                          text: "Submit",
                          btnColor: Colors.teal,
                          loading: _isLoading,
                        ),
                      ],
                    );
                  }
                }

                Map<String, dynamic> data =
                    snapshot.data!.data() as Map<String, dynamic>;
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        "Address",
                        style: TextStyle(color: Colors.black, fontSize: 35),
                      ),
                    ),
                    Container(
                      height: 65,
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                          border: Border.all(width: 1.0, color: Colors.grey),
                          borderRadius: BorderRadius.circular(8.0)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "District",
                            style: TextStyle(color: Colors.black, fontSize: 15),
                          ),
                          Text(
                            data["district"],
                            style: TextStyle(color: Colors.teal, fontSize: 15),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      height: 65,
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                          border: Border.all(width: 1.0, color: Colors.grey),
                          borderRadius: BorderRadius.circular(8.0)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "City",
                            style: TextStyle(color: Colors.black, fontSize: 15),
                          ),
                          Text(
                            data["ville"],
                            style: TextStyle(color: Colors.teal, fontSize: 15),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      height: 65,
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                          border: Border.all(width: 1.0, color: Colors.grey),
                          borderRadius: BorderRadius.circular(8.0)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Street",
                            style: TextStyle(color: Colors.black, fontSize: 15),
                          ),
                          Text(
                            data["quartier"],
                            style: TextStyle(color: Colors.teal, fontSize: 15),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      height: 110,
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                          border: Border.all(width: 1.0, color: Colors.grey),
                          borderRadius: BorderRadius.circular(8.0)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Precision",
                            style: TextStyle(color: Colors.black, fontSize: 15),
                          ),
                          Text(
                            data["plus_d_infos"],
                            style: TextStyle(color: Colors.teal, fontSize: 15),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 35),
                    Text(
                      "Modify Your address",
                      style: TextStyle(color: Colors.black, fontSize: 20),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      keyboardType: TextInputType.text,
                      textInputAction: TextInputAction.next,
                      autocorrect: false,
                      textAlignVertical: TextAlignVertical.center,
                      textAlign: TextAlign.start,
                      obscureText: false,
                      controller: _distrctController,
                      decoration: InputDecoration(
                        floatingLabelBehavior: FloatingLabelBehavior.auto,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0)),
                        hintTextDirection: TextDirection.ltr,
                        labelText: 'District',
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Enter your District please. !!';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      keyboardType: TextInputType.text,
                      textInputAction: TextInputAction.done,
                      autocorrect: false,
                      textAlignVertical: TextAlignVertical.center,
                      textAlign: TextAlign.start,
                      obscureText: false,
                      controller: _villeController,
                      decoration: InputDecoration(
                        labelText: 'City',
                        floatingLabelBehavior: FloatingLabelBehavior.auto,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0)),
                        hintTextDirection: TextDirection.ltr,
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Enter your City please. !!';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      keyboardType: TextInputType.text,
                      textInputAction: TextInputAction.done,
                      autocorrect: false,
                      textAlignVertical: TextAlignVertical.center,
                      textAlign: TextAlign.start,
                      obscureText: false,
                      controller: _quartierController,
                      decoration: InputDecoration(
                        labelText: 'Street',
                        floatingLabelBehavior: FloatingLabelBehavior.auto,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0)),
                        hintTextDirection: TextDirection.ltr,
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Enter your street please. !!';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      maxLines: 3,
                      keyboardType: TextInputType.text,
                      textInputAction: TextInputAction.done,
                      autocorrect: false,
                      textAlignVertical: TextAlignVertical.center,
                      textAlign: TextAlign.start,
                      obscureText: false,
                      controller: _moreInfosController,
                      decoration: InputDecoration(
                        labelText: 'More precision',
                        floatingLabelBehavior: FloatingLabelBehavior.auto,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0)),
                        hintTextDirection: TextDirection.ltr,
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Enter more precision yo acces to your adress !!';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 15),
                    Mainbutton(
                      onTap: _saveSettings,
                      text: "Submit",
                      btnColor: Colors.teal,
                      loading: _isLoading,
                    )
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
