import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vidalossa/screens/root/pages/profile/profileWidgets/Discount.dart';
import 'package:vidalossa/screens/root/pages/profile/profileWidgets/Favorites.dart';
import 'package:vidalossa/screens/root/pages/profile/profileWidgets/notifications.dart';
import 'package:vidalossa/screens/root/pages/profile/profileWidgets/reviews.dart';
import 'package:vidalossa/screens/root/pages/profile/profileWidgets/userDetails.dart';
import 'package:vidalossa/utils/custum_theme.dart';
import '../../../../auth/appState.dart';
import '../../../../widgets/alertDialog.dart';
import '../../../../widgets/elevatedButton.dart';
import 'options.dart';

bool _isLoading = false;

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  void initState() {
    super.initState();
  }

  final user = FirebaseAuth.instance.currentUser;
  Future<void> _signOut() async {
    try {
      setState(() => _isLoading = true);
      final auth = Provider.of<AuthBase>(context, listen: false);
      await auth.signOut();
    } catch (e) {
      print(e.toString());
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _confirmSignOut(BuildContext context) async {
    final didRequestSignOut = await showAlertDialog(
      context,
      title: "Logout",
      content: "Are you sure you want logout ?",
      cancelActionText: 'Cancel',
      defaultActionText: "Logout",
    );
    if (didRequestSignOut == true) {
      _signOut();
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthBase>(context, listen: false);

    // Name, email address, and profile photo URL
    final uSname = user!.displayName;
    final uSemail = user!.email;
    final uSphotoUrl = user!.photoURL;

    final fSname = auth.userModel?.name;
    final fSemail = auth.userModel?.email;
    final fSphotoUrl = auth.userModel?.profilePic;

    return Scaffold(
      backgroundColor: CustumTheme.BgightTeal,
      body: SingleChildScrollView(
          child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                SizedBox(
                  height: 100,
                  width: 100,
                  child: CircleAvatar(
                    backgroundImage:
                        NetworkImage('${fSphotoUrl}'),
                    radius: 100,
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(10),
                  height: 65,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${fSname}',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Colors.black),
                      ),
                      Text(
                        '${fSemail}',
                        style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: Colors.black),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Container(
              height: 420,
              padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OptionsProfile(
                    icon: Icons.person,
                    data: "Your account",
                    touch: UserDetails(),
                  ),
                  OptionsProfile(
                    icon: Icons.email,
                    data: "Notifications",
                    touch: Notifications(),
                  ),
                  OptionsProfile(
                    icon: Icons.note_add,
                    data: "Reviews",
                    touch: Reviews(),
                  ),
                  OptionsProfile(
                    icon: Icons.card_giftcard,
                    data: "Discount",
                    touch: Discount(),
                  ),
                  OptionsProfile(
                    icon: Icons.favorite,
                    data: "Favorites",
                    touch: Favorites(),
                  ),
                ],
              ),
            ),
            SizedBox(height: 15),
            Mainbutton(
              onTap: () {
                _confirmSignOut(context);
              },
              text: "L O G O U T ",
              btnColor: Colors.orange,
              loading: _isLoading,
            ),
            SizedBox(
              height: 350,
            )
          ],
        ),
      )),
    );
  }
}
