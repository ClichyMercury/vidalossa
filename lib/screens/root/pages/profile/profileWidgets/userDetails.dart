import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:vidalossa/screens/root/pages/profile/userDetailsWidgets/address.dart';
import 'package:vidalossa/screens/root/pages/profile/userDetailsWidgets/changePassword.dart';
import 'package:vidalossa/screens/root/pages/profile/userDetailsWidgets/details.dart';
import 'package:vidalossa/screens/root/pages/profile/userDetailsWidgets/infosView.dart';
import 'package:vidalossa/utils/custum_theme.dart';
import 'package:vidalossa/coponents/elevatedButton.dart';
import '../../../../../coponents/alertDialog.dart';
import '../../../../connection/connection_page.dart';
import '../card.dart';

bool _isLoading = false;

class UserDetails extends StatefulWidget {
  const UserDetails({super.key});

  @override
  State<UserDetails> createState() => _UserDetailsState();
}

class _UserDetailsState extends State<UserDetails> {
  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    // Name, email address, and profile photo URL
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
        await _deleteAccount();
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ConnectionPage()),
        );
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
              Wrap(
                spacing: 10,
                runSpacing: 15,
                children: [
                  InsuranceCard(
                    data: "Change Password",
                    touch: ChangePasswordView(),
                  ),
                  InsuranceCard(
                    data: "Infos",
                    touch: InfosView(),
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
              )
            ],
          ),
        ),
      ),
    );
  }
}
