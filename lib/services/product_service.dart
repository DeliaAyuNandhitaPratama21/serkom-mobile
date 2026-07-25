import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'dart:io';

class ProductService {

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  final FirebaseStorage _storage =
      FirebaseStorage.instance;


  Future<String> uploadImage(File image) async {

    final fileName =
        DateTime.now().millisecondsSinceEpoch.toString();

    final ref = _storage
        .ref()
        .child('products/$fileName.jpg');


    await ref.putFile(image);


    return await ref.getDownloadURL();
  }


  Future<void> addProduct({
    required String name,
    required String category,
    required String description,
    required int price,
    required File image,
    required bool isPopular,
    required bool isAvailable,
    required double rating,
  }) async {


    String imageUrl =
        await uploadImage(image);


    await _firestore
        .collection('products')
        .add({

      "name": name,
      "category": category,
      "description": description,
      "price": price,
      "imageUrl": imageUrl,
      "isPopular": isPopular,
      "isAvailable": isAvailable,
      "rating": rating,

    });

  }

}