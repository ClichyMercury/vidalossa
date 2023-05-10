import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

final user = FirebaseAuth.instance.currentUser;

class databaseManager {
  Future getUserDetails() async {
    List settings = [];
    try {
      await FirebaseFirestore.instance
          .collection('userDetails')
          .doc(user!.uid)
          .get()
          .then((value) {});
      return settings;
    } catch (e) {
      print(e.toString());
      return null;
    }
  }

  Future getUserAddress() async {
    List settings = [];
    try {
      await FirebaseFirestore.instance
          .collection('userAddress')
          .doc(user!.uid)
          .get()
          .then((value) {});
      return settings;
    } catch (e) {
      print(e.toString());
      return null;
    }
  }
}
