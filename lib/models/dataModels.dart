import 'package:cloud_firestore/cloud_firestore.dart';

class DataModel {
  final String? name;
  final String? description;
  final String? category;
  final String? price;

  DataModel({this.name, this.description, this.category, this.price});

  //Create a method to convert QuerySnapshot from Cloud Firestore to a list of objects of this DataModel
  //This function in essential to the working of FirestoreSearchScaffold

  List<DataModel> dataListFromSnapshot(QuerySnapshot querySnapshot) {
    return querySnapshot.docs.map((snapshot) {
      final Map<String, dynamic> dataMap =
          snapshot.data() as Map<String, dynamic>;

      return DataModel(
          name: dataMap['title'],
          description: dataMap['description'],
          category: dataMap['category'],
          price: dataMap['price']);
    }).toList();
  }
}
