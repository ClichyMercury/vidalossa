import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseManager {
  Future getChatList() async {
    List chatList = [];
    try {
      await FirebaseFirestore.instance
          .collection('messages')
          .get()
          .then((value) {
        for (var element in value.docs) {
          chatList.add(element.data());
        }
      });
      return chatList;
    } catch (e) {
      print(e.toString());
      return null;
    }
  }
}
