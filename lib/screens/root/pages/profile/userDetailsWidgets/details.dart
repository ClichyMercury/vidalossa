import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:vidalossa/coponents/alertDialog.dart';
import 'package:vidalossa/coponents/loader.dart';

import '../../../../../coponents/elevatedButton.dart';
import '../../../../../data/databaseManager.dart';
import '../../../../../utils/custum_theme.dart';

class SettingsForm extends StatefulWidget {
  @override
  _SettingsFormState createState() => _SettingsFormState();
}

class _SettingsFormState extends State<SettingsForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _birthdayController = TextEditingController();
  bool _isLoading = false;
  final user = FirebaseAuth.instance.currentUser;

  List _userdetails = [];

  @override
  void initState() {
    super.initState();
    fecthdatabaseList();
  }

  fecthdatabaseList() async {
    dynamic resultant = await databaseManager().getUserDetails();

    if (resultant == null) {
      print("Unable to retrive");
    } else {
      setState(() {
        _userdetails = resultant;
      });
    }
  }

  @override
  void dispose() {
    _phoneNumberController.dispose();
    _birthdayController.dispose();
    super.dispose();
  }

  void _saveSettings() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });
      await Firebase.initializeApp();

      CollectionReference users =
          FirebaseFirestore.instance.collection('userDetails');

      String userId = user!.uid;

      await users.doc(userId).set({
        'numero_telephone': _phoneNumberController.text,
        'date_anniversaire': _birthdayController.text,
      });

      showAlertDialog(context,
          title: "Details saved !",
          content: "Details saved succefully",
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
                  .collection('userDetails')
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
                            "Add Details",
                            style: TextStyle(color: Colors.black, fontSize: 35),
                          ),
                        ),
                        SizedBox(height: 25),
                        TextFormField(
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.next,
                          autocorrect: false,
                          textAlignVertical: TextAlignVertical.center,
                          textAlign: TextAlign.start,
                          obscureText: false,
                          controller: _phoneNumberController,
                          decoration: InputDecoration(
                            floatingLabelBehavior: FloatingLabelBehavior.auto,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0)),
                            hintTextDirection: TextDirection.ltr,
                            labelText: 'Phone numbers',
                          ),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Enter your phone number please. !!';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 10),
                        TextFormField(
                          keyboardType: TextInputType.name,
                          textInputAction: TextInputAction.done,
                          autocorrect: false,
                          textAlignVertical: TextAlignVertical.center,
                          textAlign: TextAlign.start,
                          obscureText: false,
                          controller: _birthdayController,
                          decoration: InputDecoration(
                            labelText: 'Birthday',
                            floatingLabelBehavior: FloatingLabelBehavior.auto,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0)),
                            hintTextDirection: TextDirection.ltr,
                          ),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Enter your Birthday please. !!';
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
                        "Details",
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
                            "Birthday",
                            style: TextStyle(color: Colors.black, fontSize: 18),
                          ),
                          Text(
                            data["date_anniversaire"],
                            style: TextStyle(color: Colors.teal, fontSize: 18),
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
                            "Phone number",
                            style: TextStyle(color: Colors.black, fontSize: 18),
                          ),
                          Text(
                            data["numero_telephone"],
                            style: TextStyle(color: Colors.teal, fontSize: 15),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 35),
                    Text(
                      "Modify Your informations",
                      style: TextStyle(color: Colors.black, fontSize: 20),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.next,
                      autocorrect: false,
                      textAlignVertical: TextAlignVertical.center,
                      textAlign: TextAlign.start,
                      obscureText: false,
                      controller: _phoneNumberController,
                      decoration: InputDecoration(
                        floatingLabelBehavior: FloatingLabelBehavior.auto,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0)),
                        hintTextDirection: TextDirection.ltr,
                        labelText: 'Phone numbers',
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Enter your phone number please. !!';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      keyboardType: TextInputType.name,
                      textInputAction: TextInputAction.done,
                      autocorrect: false,
                      textAlignVertical: TextAlignVertical.center,
                      textAlign: TextAlign.start,
                      obscureText: false,
                      controller: _birthdayController,
                      decoration: InputDecoration(
                        labelText: 'Birthday',
                        floatingLabelBehavior: FloatingLabelBehavior.auto,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0)),
                        hintTextDirection: TextDirection.ltr,
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Enter your Birthday please. !!';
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
