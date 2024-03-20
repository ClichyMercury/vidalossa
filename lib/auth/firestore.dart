import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:vidalossa/models/product.dart';
import '../models/cart.dart';

class FirestoreUtil {
  static const String productCollection = 'product';
  static const String customerCollection = 'customers';
  static const String cartCollection = 'cart';

  static Future<List<Product>> getProducts(List<String>? ids) async {
    try {
      final productRef = FirebaseFirestore.instance
          .collection(productCollection)
          .withConverter<Product>(
              fromFirestore: (snapshot, _) =>
                  Product.fromJson(snapshot.data()!),
              toFirestore: (product, _) => product.toJson());
      QuerySnapshot<Product> productDoc;
      if (ids != null && ids.isNotEmpty) {
        productDoc = await productRef.where('id', whereIn: ids).get();
      } else {
        productDoc = await productRef.get();
      }
      return productDoc.docs.map((e) => e.data()).toList();
    } on FirebaseException catch (e, stackTrace) {
      log("Error getting products", stackTrace: stackTrace, error: e);
    }
    return [];
  }

  static Future<List<Cart>> getCart(User? user) async {
    List<Cart> carts = [];
    try {
      final cartRef = await FirebaseFirestore.instance
          .collection(customerCollection)
          .doc(user?.uid)
          .collection(cartCollection)
          .get();
      List<String> productIds = [];
      for (var element in cartRef.docs) {
        productIds.add(element['id']);
      }
      List<Product> products = await getProducts(productIds);
      for (var element in cartRef.docs) {
        Product product = products.firstWhere((prod) => prod.id == element.id);
        var json = product.toJson();
        json['count'] = element['count'];
        carts.add(Cart.fromJson(json));
      }
    } on FirebaseAuthException catch (e, stackTrace) {
      log("Error getting cart", stackTrace: stackTrace, error: e);
    }
    return carts;
  }

  static double getCartTotal(List<Cart> carts) {
    double total = 0;
    for (Cart cart in carts) {
      total += cart.price * cart.count;
    }
    return total;
  }

  static Future<List<Product>> getBabyArticlesProducts(
      List<String>? ids) async {
    try {
      final productRef = FirebaseFirestore.instance
          .collection('categories')
          .doc('baby_articles')
          .collection('products')
          .withConverter<Product>(
              fromFirestore: (snapshot, _) =>
                  Product.fromJson(snapshot.data()!),
              toFirestore: (product, _) => product.toJson());
      QuerySnapshot<Product> productDoc;
      if (ids != null && ids.isNotEmpty) {
        productDoc = await productRef.where('id', whereIn: ids).get();
      } else {
        productDoc = await productRef.get();
      }
      return productDoc.docs.map((e) => e.data()).toList();
    } on FirebaseException catch (e, stackTrace) {
      log("Error getting products", stackTrace: stackTrace, error: e);
    }
    return [];
  }

  static Future<List<Product>> getBeautyArticlesProducts(
      List<String>? ids) async {
    try {
      final productRef = FirebaseFirestore.instance
          .collection('categories')
          .doc('beauty')
          .collection('products')
          .withConverter<Product>(
              fromFirestore: (snapshot, _) =>
                  Product.fromJson(snapshot.data()!),
              toFirestore: (product, _) => product.toJson());
      QuerySnapshot<Product> productDoc;
      if (ids != null && ids.isNotEmpty) {
        productDoc = await productRef.where('id', whereIn: ids).get();
      } else {
        productDoc = await productRef.get();
      }
      return productDoc.docs.map((e) => e.data()).toList();
    } on FirebaseException catch (e, stackTrace) {
      log("Error getting products", stackTrace: stackTrace, error: e);
    }
    return [];
  }

  static Future<List<Product>> getCarArticlesProducts(List<String>? ids) async {
    try {
      final productRef = FirebaseFirestore.instance
          .collection('categories')
          .doc('car_articles')
          .collection('products')
          .withConverter<Product>(
              fromFirestore: (snapshot, _) =>
                  Product.fromJson(snapshot.data()!),
              toFirestore: (product, _) => product.toJson());
      QuerySnapshot<Product> productDoc;
      if (ids != null && ids.isNotEmpty) {
        productDoc = await productRef.where('id', whereIn: ids).get();
      } else {
        productDoc = await productRef.get();
      }
      return productDoc.docs.map((e) => e.data()).toList();
    } on FirebaseException catch (e, stackTrace) {
      log("Error getting products", stackTrace: stackTrace, error: e);
    }
    return [];
  }

  static Future<List<Product>> getElectronicsProducts(List<String>? ids) async {
    try {
      final productRef = FirebaseFirestore.instance
          .collection('categories')
          .doc('electronics')
          .collection('products')
          .withConverter<Product>(
              fromFirestore: (snapshot, _) =>
                  Product.fromJson(snapshot.data()!),
              toFirestore: (product, _) => product.toJson());
      QuerySnapshot<Product> productDoc;
      if (ids != null && ids.isNotEmpty) {
        productDoc = await productRef.where('id', whereIn: ids).get();
      } else {
        productDoc = await productRef.get();
      }
      return productDoc.docs.map((e) => e.data()).toList();
    } on FirebaseException catch (e, stackTrace) {
      log("Error getting products", stackTrace: stackTrace, error: e);
    }
    return [];
  }

  static Future<List<Product>> getFarmersProducts(List<String>? ids) async {
    try {
      final productRef = FirebaseFirestore.instance
          .collection('categories')
          .doc('farmers')
          .collection('products')
          .withConverter<Product>(
              fromFirestore: (snapshot, _) =>
                  Product.fromJson(snapshot.data()!),
              toFirestore: (product, _) => product.toJson());
      QuerySnapshot<Product> productDoc;
      if (ids != null && ids.isNotEmpty) {
        productDoc = await productRef.where('id', whereIn: ids).get();
      } else {
        productDoc = await productRef.get();
      }
      return productDoc.docs.map((e) => e.data()).toList();
    } on FirebaseException catch (e, stackTrace) {
      log("Error getting products", stackTrace: stackTrace, error: e);
    }
    return [];
  }

  static Future<List<Product>> getHousesProducts(List<String>? ids) async {
    try {
      final productRef = FirebaseFirestore.instance
          .collection('categories')
          .doc('houses')
          .collection('products')
          .withConverter<Product>(
              fromFirestore: (snapshot, _) =>
                  Product.fromJson(snapshot.data()!),
              toFirestore: (product, _) => product.toJson());
      QuerySnapshot<Product> productDoc;
      if (ids != null && ids.isNotEmpty) {
        productDoc = await productRef.where('id', whereIn: ids).get();
      } else {
        productDoc = await productRef.get();
      }
      return productDoc.docs.map((e) => e.data()).toList();
    } on FirebaseException catch (e, stackTrace) {
      log("Error getting products", stackTrace: stackTrace, error: e);
    }
    return [];
  }

  static Future<List<Product>> getMenStyleProducts(List<String>? ids) async {
    try {
      final productRef = FirebaseFirestore.instance
          .collection('categories')
          .doc('men_style')
          .collection('products')
          .withConverter<Product>(
              fromFirestore: (snapshot, _) =>
                  Product.fromJson(snapshot.data()!),
              toFirestore: (product, _) => product.toJson());
      QuerySnapshot<Product> productDoc;
      if (ids != null && ids.isNotEmpty) {
        productDoc = await productRef.where('id', whereIn: ids).get();
      } else {
        productDoc = await productRef.get();
      }
      return productDoc.docs.map((e) => e.data()).toList();
    } on FirebaseException catch (e, stackTrace) {
      log("Error getting products", stackTrace: stackTrace, error: e);
    }
    return [];
  }

  static Future<List<Product>> getPhonesProducts(List<String>? ids) async {
    try {
      final productRef = FirebaseFirestore.instance
          .collection('categories')
          .doc('phones')
          .collection('products')
          .withConverter<Product>(
              fromFirestore: (snapshot, _) =>
                  Product.fromJson(snapshot.data()!),
              toFirestore: (product, _) => product.toJson());
      QuerySnapshot<Product> productDoc;
      if (ids != null && ids.isNotEmpty) {
        productDoc = await productRef.where('id', whereIn: ids).get();
      } else {
        productDoc = await productRef.get();
      }
      return productDoc.docs.map((e) => e.data()).toList();
    } on FirebaseException catch (e, stackTrace) {
      log("Error getting products", stackTrace: stackTrace, error: e);
    }
    return [];
  }

  static Future<List<Product>> getSportArticlesProducts(
      List<String>? ids) async {
    try {
      final productRef = FirebaseFirestore.instance
          .collection('categories')
          .doc('sport_article')
          .collection('products')
          .withConverter<Product>(
              fromFirestore: (snapshot, _) =>
                  Product.fromJson(snapshot.data()!),
              toFirestore: (product, _) => product.toJson());
      QuerySnapshot<Product> productDoc;
      if (ids != null && ids.isNotEmpty) {
        productDoc = await productRef.where('id', whereIn: ids).get();
      } else {
        productDoc = await productRef.get();
      }
      return productDoc.docs.map((e) => e.data()).toList();
    } on FirebaseException catch (e, stackTrace) {
      log("Error getting products", stackTrace: stackTrace, error: e);
    }
    return [];
  }

  static Future<List<Product>> getVideoGamesProducts(List<String>? ids) async {
    try {
      final productRef = FirebaseFirestore.instance
          .collection('categories')
          .doc('video_games')
          .collection('products')
          .withConverter<Product>(
              fromFirestore: (snapshot, _) =>
                  Product.fromJson(snapshot.data()!),
              toFirestore: (product, _) => product.toJson());
      QuerySnapshot<Product> productDoc;
      if (ids != null && ids.isNotEmpty) {
        productDoc = await productRef.where('id', whereIn: ids).get();
      } else {
        productDoc = await productRef.get();
      }
      return productDoc.docs.map((e) => e.data()).toList();
    } on FirebaseException catch (e, stackTrace) {
      log("Error getting products", stackTrace: stackTrace, error: e);
    }
    return [];
  }

  static Future<List<Product>> getWomenStyleProducts(List<String>? ids) async {
    try {
      final productRef = FirebaseFirestore.instance
          .collection('categories')
          .doc('women_style')
          .collection('products')
          .withConverter<Product>(
              fromFirestore: (snapshot, _) =>
                  Product.fromJson(snapshot.data()!),
              toFirestore: (product, _) => product.toJson());
      QuerySnapshot<Product> productDoc;
      if (ids != null && ids.isNotEmpty) {
        productDoc = await productRef.where('id', whereIn: ids).get();
      } else {
        productDoc = await productRef.get();
      }
      return productDoc.docs.map((e) => e.data()).toList();
    } on FirebaseException catch (e, stackTrace) {
      log("Error getting products", stackTrace: stackTrace, error: e);
    }
    return [];
  }
}
