import 'dart:io';
import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:vidalossa/models/user_model.dart';
import 'package:vidalossa/widgets/imagePickerr.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class AuthBase {
  User? get currentUser;
  UserModel? get userModel; 

  Stream<User?> authStateChanges();
  Future<void> signOut();
  Future getDataFromFirestore();
  Future<void> resetPassword(String email);
  Future<User> signInWithGoogle();
  Future saveUserDataToSP();
  Future getDataFromSP();
  Future<void> saveUserDataToFirebase({
    required BuildContext context,
    required UserModel userModel,
    required File profilePic,
    required Function onSuccess,
  });
  Future<User> signInWithEmailAndPassword(String email, String password);
  Future<User> createUserWithEmailAndPassword(String email, String password);
}

class Auth implements AuthBase {
  String? _uid;
  UserModel? _userModel;

  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseStorage _firebaseStorage = FirebaseStorage.instance;

  @override
  Stream<User?> authStateChanges() => _firebaseAuth.authStateChanges();

  @override
  User? get currentUser => _firebaseAuth.currentUser;

  @override
  UserModel? get userModel => _userModel; 

  @override
  Future<User> signInWithEmailAndPassword(String email, String password) async {
    final userCredential = await _firebaseAuth.signInWithCredential(
      EmailAuthProvider.credential(email: email, password: password),
    );
    return userCredential.user!;
  }

  @override
  Future<User> createUserWithEmailAndPassword(
      String email, String password) async {
    final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email, password: password);
    return userCredential.user!;
  }

  @override
  Future<User> signInWithGoogle() async {
    final googleSignIn = GoogleSignIn();
    final googleUser = await googleSignIn.signIn();
    if (googleUser != null) {
      final googleAuth = await googleUser.authentication;
      if (googleAuth.idToken != null) {
        final userCredential = await _firebaseAuth
            .signInWithCredential(GoogleAuthProvider.credential(
          idToken: googleAuth.idToken,
          accessToken: googleAuth.accessToken,
        ));
        return userCredential.user!;
      } else {
        throw FirebaseAuthException(
          code: 'ERROR_MISSING_GOOGLE_ID_TOKEN',
          message: 'missing Google ID Token',
        );
      }
    } else {
      throw FirebaseAuthException(
        code: 'ERROR_ABORTED_BY_USER',
        message: 'Sign in aborted by user',
      );
    }
  }

  @override
  Future<void> saveUserDataToFirebase({
    required BuildContext context,
    required UserModel userModel,
    required File profilePic,
    required Function onSuccess,
  }) async {
    try {
      // uploading image to firebase storage.
      await storeFileToStorage("profilePic/$_uid", profilePic).then((value) {
        userModel.profilePic = value;
        userModel.createdAt = DateTime.now().millisecondsSinceEpoch.toString();
        userModel.uid = _firebaseAuth.currentUser!.uid;
      });
      _userModel = userModel;

      // uploading to database
      await _firebaseFirestore
          .collection("customers")
          .doc(_firebaseAuth.currentUser!.uid)
          .set(userModel.toMap())
          .then((value) {
        onSuccess();
        print(userModel);
      });
    } on FirebaseAuthException catch (e) {
      // ignore: use_build_context_synchronously
      showSnackBar(context, e.message.toString());
    }
  }

  @override
  Future<void> getDataFromFirestore() async {
    DocumentSnapshot snapshot = await _firebaseFirestore
        .collection("customers")
        .doc(_firebaseAuth.currentUser!.uid)
        .get();

    _userModel = UserModel(
      name: snapshot['name'],
      email: snapshot['email'],
      createdAt: snapshot['createdAt'],
      address: snapshot['address'],
      uid: snapshot['uid'],
      profilePic: snapshot['profilePic'],
      phoneNumber: snapshot['phoneNumber'],
    );
    _uid = _userModel!.uid;
  }

  // STORING DATA LOCALLY
  @override
  Future saveUserDataToSP() async {
    SharedPreferences s = await SharedPreferences.getInstance();
    await s.setString("user_model", jsonEncode(userModel!.toMap()));
  }

  @override
  Future getDataFromSP() async {
    SharedPreferences s = await SharedPreferences.getInstance();
    String data = s.getString("user_model") ?? '';
    _userModel = UserModel.fromMap(jsonDecode(data));
    _uid = _userModel!.uid;
  }

  @override
  Future<void> signOut() async {
    SharedPreferences s = await SharedPreferences.getInstance();
    final googleSignIn = GoogleSignIn();
    await googleSignIn.signOut();
    await _firebaseAuth.signOut();
    s.clear();
  }

  Future<String> storeFileToStorage(String ref, File file) async {
    UploadTask uploadTask = _firebaseStorage.ref().child(ref).putFile(file);
    TaskSnapshot snapshot = await uploadTask;
    String downloadUrl = await snapshot.ref.getDownloadURL();
    return downloadUrl;
  }

  @override
  Future<void> resetPassword(String email) async {
    await _firebaseAuth.sendPasswordResetEmail(email: email);
  }

  Stream<User?> get user => _firebaseAuth.authStateChanges();
}
