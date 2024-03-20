import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vidalossa/models/user_model.dart';
import 'package:vidalossa/screens/root/root.dart';
import 'dart:io';
import 'package:vidalossa/widgets/PWtextfield.dart';
import 'package:vidalossa/widgets/elevatedButton.dart';
import 'package:vidalossa/widgets/imagePickerr.dart';
import 'package:vidalossa/widgets/textfield.dart';
import 'package:vidalossa/screens/connection/connection_page.dart';
import '../../auth/appState.dart';
import '../../auth/landing_page.dart';
import '../../widgets/show_exception_alert.dart';
import '../../widgets/alertDialog.dart';
import '../../utils/custum_theme.dart';

TextEditingController emailCtrl = TextEditingController();
TextEditingController pwCtrl = TextEditingController();
TextEditingController nameCtrl = TextEditingController();
TextEditingController numCtrl = TextEditingController();
TextEditingController addressCtrl = TextEditingController();
TextEditingController birthdayCtrl = TextEditingController();
final user = FirebaseAuth.instance.currentUser!;
bool _isLoading = false;
bool isPolicyAccepted = false;
File? image;

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // for selecting image
  void selectImage() async {
    image = await pickImage(context);
    setState(() {});
  }

  void _submit(context) async {
    try {
      setState(() => _isLoading = true);
      final auth = Provider.of<AuthBase>(context, listen: false);
      await auth.createUserWithEmailAndPassword(emailCtrl.text, pwCtrl.text);
      await user.sendEmailVerification();
      print(user.uid);
      Navigator.push(
          context, MaterialPageRoute(builder: (builder) => LandingPage()));
    } on FirebaseAuthException catch (e) {
      print(e.toString());
      showExecptionALertDialog(
        context,
        title: 'Sign in failed',
        exception: e,
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustumTheme.BgightTeal,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Center(
                    child: Row(
                  children: [
                    Image.asset("assets/images/LogoSample.png"),
                    InkWell(
                      onTap: () => selectImage(),
                      child: image == null
                          ? const CircleAvatar(
                              backgroundColor: CustumTheme.Teal,
                              radius: 50,
                              child: Icon(
                                Icons.account_circle,
                                size: 50,
                                color: Colors.white,
                              ),
                            )
                          : CircleAvatar(
                              backgroundImage: FileImage(image!),
                              radius: 50,
                            ),
                    ),
                  ],
                )),
                textFild(
                    hintTxt: "Name",
                    controller: nameCtrl,
                    keyBordType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                    enabled: true,
                    prefixIcon: Icons.person),
                SizedBox(height: 10),
                textFild(
                    hintTxt: "Number",
                    controller: numCtrl,
                    keyBordType: TextInputType.number,
                    textInputAction: TextInputAction.next,
                    enabled: true,
                    prefixIcon: Icons.numbers),
                SizedBox(height: 10),
                textFild(
                    hintTxt: "Email",
                    controller: emailCtrl,
                    keyBordType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    enabled: true,
                    prefixIcon: Icons.login),
                SizedBox(height: 10),
                textFild(
                    hintTxt: "address",
                    controller: addressCtrl,
                    keyBordType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    enabled: true,
                    prefixIcon: Icons.map),
                SizedBox(height: 10),
                PWtextFild(
                    controller: pwCtrl,
                    enabled: true,
                    textInputAction: TextInputAction.done,
                    hintTxt: "password",
                    keyBordType: TextInputType.visiblePassword),
                SizedBox(height: 25),
                Row(
                  children: [
                    Checkbox(
                      activeColor: CustumTheme.Teal,
                      value: isPolicyAccepted,
                      onChanged: (value) {
                        setState(() {
                          isPolicyAccepted = value!;
                        });
                      },
                    ),
                    const Text(
                      "By creating your account\nyou accept the conditions\nof use of your data as\npart of the improvement of\nour services",
                      style: TextStyle(
                          fontWeight: FontWeight.w500, color: Colors.black),
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                Mainbutton(
                  onTap: () {
                    if (emailCtrl.text.isNotEmpty && pwCtrl.text.isNotEmpty) {
                      if (isPolicyAccepted) {
                        storeData();
                        _submit(context);
                      }
                    } else {
                      showAlertDialog(context,
                          title: "Email or Password",
                          content:
                              "Make sure Email Field and Password Field is not empty before Submit",
                          defaultActionText: "OK");
                    }
                  },
                  text: "S I G N   U P",
                  btnColor: isPolicyAccepted
                      ? CustumTheme.Teal
                      : CustumTheme.Teal.withOpacity(0.3),
                  loading: _isLoading,
                ),
                const SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Already an account ?  ",
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (builder) => const ConnectionPage()));
                      },
                      child: const Text(
                        "Login here",
                        style: TextStyle(
                            fontWeight: FontWeight.w500,
                            color: CustumTheme.Teal),
                      ),
                    )
                  ],
                )
              ]),
        ),
      ),
    );
  }

  // store user data to database
  void storeData() async {
    final ap = Provider.of<AuthBase>(context, listen: false);
    UserModel userModel = UserModel(
      name: nameCtrl.text.trim(),
      email: emailCtrl.text.trim(),
      address: addressCtrl.text.trim(),
      profilePic: "",
      createdAt: "",
      phoneNumber: int.parse(numCtrl.text),
      uid: "",
    );
    if (image != null) {
      ap.saveUserDataToFirebase(
        context: context,
        userModel: userModel,
        profilePic: image!,
        onSuccess: () {
          ap.saveUserDataToSP().then(
                (value) => ap
                    .signInWithEmailAndPassword(emailCtrl.text, pwCtrl.text)
                    .then(
                      (value) => Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const BaseApp(),
                          ),
                          (route) => false),
                    ),
              );
        },
      );
    } else {
      showSnackBar(context, "Please upload your profile photo");
    }
  }
}
