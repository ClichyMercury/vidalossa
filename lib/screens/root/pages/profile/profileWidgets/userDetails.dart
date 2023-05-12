import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:vidalossa/screens/root/pages/profile/userDetailsWidgets/address.dart';
import 'package:vidalossa/screens/root/pages/profile/userDetailsWidgets/details.dart';
import 'package:vidalossa/utils/custum_theme.dart';
import 'package:vidalossa/coponents/elevatedButton.dart';
import '../../../../../coponents/alertDialog.dart';
/* import '../../../../connection/connection_page.dart'; */
import '../card.dart';

bool _isLoading = false;

/* lors de la deconnection on a un probleme en effet , la page est detruite et nous avons 
plus accès a l'application ; ici nous allons faire une redirection vers la page de conncetion
pour si lon a envie recreer un nouveau compte */

class UserDetails extends StatefulWidget {
  const UserDetails({super.key});

  @override
  State<UserDetails> createState() => _UserDetailsState();
}

class _UserDetailsState extends State<UserDetails> {
  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    final name = user!.displayName;
    final email = user.email;
    final photoUrl = user.photoURL;

    Future<void> _deleteAccount() async {
      try {
        setState(() => _isLoading = true);
        await user.delete();
      } catch (e) {
        print(e.toString());
      } finally {
        setState(() => _isLoading = false);
      }
    }

    Future<void> _confirmDeleteAccount(BuildContext context) async {
      final didRequestSignOut = await showAlertDialog(
        context,
        title: "Logout",
        content: "Are you sure you want delete your account ?",
        cancelActionText: 'Cancel',
        defaultActionText: "DELETE",
      );
      if (didRequestSignOut == true) {
/*         Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => ConnectionPage()),
        ); */
        _deleteAccount();
      }
    }

    final uid = user.uid;
    return Scaffold(
      backgroundColor: CustumTheme.BgightTeal,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                height: 150,
                width: 150,
                child: CircleAvatar(
                  backgroundImage: NetworkImage('${photoUrl}'),
                  radius: 100,
                ),
              ),
              SizedBox(height: 15),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${name}',
                    style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w800,
                        color: Colors.black),
                  ),
                  SizedBox(height: 10),
                  Text(
                    '${email}',
                    style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w400,
                        color: Colors.black),
                  ),
                  SizedBox(height: 10),
                  Text(
                    uid,
                    style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w400,
                        color: Colors.black),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Wrap(
                spacing: 10,
                runSpacing: 15,
                children: [
                  InsuranceCard(
                    data: "Details",
                    touch: SettingsForm(),
                  ),
                  InsuranceCard(
                    data: "Address",
                    touch: adressForm(),
                  )
                ],
              ),
              SizedBox(height: 15),
              Mainbutton(
                onTap: () {
                  _confirmDeleteAccount(context);
                },
                text: "Delete account",
                btnColor: Colors.red,
                loading: _isLoading,
              ),
              SizedBox(height: 25),
              Container(
                height: 300,
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 25),
                child: Column(
                  children: [
                    Image.asset(
                        'assets/images/f2684710-1dea-45e9-99a7-91fe7dd0c4dc-removebg-preview copie.png'),
                    Text(
                      "Copyright ©2023, All Right Reserved",
                      style: TextStyle(color: Colors.black, fontSize: 15),
                    ),
                    Text(
                      "Powered By GS Enterprises Inc.",
                      style: TextStyle(color: Colors.black, fontSize: 15),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
