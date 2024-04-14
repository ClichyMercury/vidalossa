import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:vidalossa/screens/connection/connectionStatusScreen.dart';
import 'package:vidalossa/widgets/PWtextfield.dart';
import 'package:vidalossa/widgets/elevatedButton.dart';
import 'package:vidalossa/widgets/textfield.dart';
import 'package:vidalossa/screens/connection/register_page.dart';
import 'package:vidalossa/screens/connection/resetPassword.dart';
import '../../auth/appState.dart';
import '../../widgets/show_exception_alert.dart';
import '../../widgets/alertDialog.dart';
import '../../utils/custum_theme.dart';

class ConnectionPage extends StatefulWidget {
  const ConnectionPage({super.key});

  @override
  State<ConnectionPage> createState() => _ConnectionPageState();
}

class _ConnectionPageState extends State<ConnectionPage> {
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;
  List<ConnectivityResult> _connectionStatus = [ConnectivityResult.none];
  TextEditingController emailCtrl = TextEditingController();
  TextEditingController pwCtrl = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    initConnectivity();
    _connectivitySubscription =
        Connectivity().onConnectivityChanged.listen(_updateConnectionStatus);
    super.initState();
  }

  void _showSignInError(BuildContext context, Exception exception) {
    if (exception is FirebaseException &&
        exception.code == 'ERROR_ABORTED_BY_USER') {
      return;
    }
    showExecptionALertDialog(
      context,
      title: 'Sign in failed',
      exception: exception,
    );
  }

  void _submit(context) async {
    try {
      setState(() => _isLoading = true);
      final auth = Provider.of<AuthBase>(context, listen: false);
      await auth.signInWithEmailAndPassword(emailCtrl.text, pwCtrl.text);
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

  Future<void> _signInWithGoogle(context) async {
    try {
      setState(() => _isLoading = true);
      final auth = Provider.of<AuthBase>(context, listen: false);
      await auth.signInWithGoogle();
    } on Exception catch (e) {
      _showSignInError(context, e);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> initConnectivity() async {
    List<ConnectivityResult> result;
    try {
      result = await Connectivity().checkConnectivity();
    } on PlatformException catch (e) {
      print('Error: $e');
      return;
    }

    if (!mounted) {
      return;
    }
    if (result == [ConnectivityResult.mobile] ||
        result == [ConnectivityResult.wifi] ||
        result == [ConnectivityResult.vpn]) {
      _updateConnectionStatus(result);
    }
  }

  Future<void> _updateConnectionStatus(List<ConnectivityResult> result) async {
    setState(() {
      _connectionStatus = result;
    });
  }

  @override
  void dispose() {
    _connectivitySubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_connectionStatus == [ConnectivityResult.none]) {
      return const ConnectionStatusScreen();
    } else {
      return Scaffold(
        backgroundColor: CustumTheme.BgightTeal,
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(15),
            child: Column(children: [
              Center(child: Image.asset("assets/images/LogoSample.png")),
              SizedBox(height: 25),
              textFild(
                  hintTxt: "Email",
                  controller: emailCtrl,
                  enabled: true,
                  keyBordType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  prefixIcon: Icons.login),
              SizedBox(height: 20),
              PWtextFild(
                  controller: pwCtrl,
                  enabled: true,
                  hintTxt: "password",
                  textInputAction: TextInputAction.done,
                  keyBordType: TextInputType.visiblePassword),
              SizedBox(height: 13.5),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (builder) => const ResetPassword()));
                    },
                    child: Text(
                      "Forgot Password ?",
                      style: TextStyle(color: Colors.black, fontSize: 17),
                    )),
              ),
              SizedBox(height: 13.5),
              Mainbutton(
                onTap: () {
                  if (emailCtrl.text.isNotEmpty && pwCtrl.text.isNotEmpty) {
                    _submit(context);
                  } else {
                    showAlertDialog(context,
                        title: "Email or Password",
                        content:
                            "Make sure Email Field and Password Field is not empty before Submit",
                        defaultActionText: "OK");
                  }
                },
                text: "L  O  G  I  N",
                btnColor: CustumTheme.Teal,
                loading: _isLoading,
              ),
              SizedBox(height: 20.5),
              Text(
                "or",
                style: TextStyle(fontSize: 17),
              ),
              SizedBox(height: 20.5),
              Mainbutton(
                  image: "Google.png",
                  btnColor: CustumTheme.lightTeal,
                  loading: false,
                  onTap: () => _signInWithGoogle(context),
                  text: 'Google'),
              SizedBox(height: 20.5),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account ?  ",
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (builder) => const RegisterPage()));
                    },
                    child: const Text(
                      "Create here",
                      style: TextStyle(
                          fontWeight: FontWeight.w500, color: CustumTheme.Teal),
                    ),
                  )
                ],
              )
            ]),
          ),
        ),
      );
    }
  }
}
