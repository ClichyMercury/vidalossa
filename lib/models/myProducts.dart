import 'package:cloud_firestore/cloud_firestore.dart';

class MyProducts {
  final String id;
  final String title;
  final String description;
  final String image;
  final double price;

  MyProducts({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.image
  });

  factory MyProducts.fromSnapshot(DocumentSnapshot snapshot) {
    Map<String, dynamic> data = snapshot.data() as Map<String, dynamic>;
    return MyProducts(
      id: data['id'],
      title: data['title'],
      description: data['description'],
      image: data['image'],
      price: data['price'],

    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'image': image,
      'price': price,
      'id': id,
    };
  }

}
