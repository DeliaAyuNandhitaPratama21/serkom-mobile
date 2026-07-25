import 'package:cafenest_app/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cafenest_app/models/product_model.dart';

class FirestoreService {
  FirestoreService._();

  static final FirestoreService instance = FirestoreService._();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _products =>
      _firestore.collection('products');

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection('users');

  // ==========================
  // CREATE USER
  // ==========================
  Future<void> saveUser(UserModel user) async {
    await _users.doc(user.uid).set(user.toMap());
  }

  // ==========================
  // GET USER
  // ==========================
  Future<UserModel?> getUser(String uid) async {
    final doc = await _users.doc(uid).get();

    if (!doc.exists) return null;

    return UserModel.fromMap(doc.data()!);
  }

  // ==========================
  // UPDATE USER
  // ==========================
  Future<void> updateUser(UserModel user) async {
    await _users.doc(user.uid).update(user.toMap());
  }

  // ==========================
  // DELETE USER
  // ==========================
  Future<void> deleteUser(String uid) async {
    await _users.doc(uid).delete();
  }

  // ==========================
  // GET ALL PRODUCTS
  // ==========================
  Future<List<ProductModel>> getProducts() async {
    final snapshot = await _products
        .orderBy('totalSold', descending: true)
        .get();

    return snapshot.docs
        .map((doc) => ProductModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  Stream<List<ProductModel>> streamProducts() {
    return _products.orderBy('totalSold', descending: true).snapshots().map((
      snapshot,
    ) {
      return snapshot.docs
          .map((doc) => ProductModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  // ==========================
  // ADD PRODUCT
  // ==========================
  Future<void> addProduct(ProductModel product) async {
    await _products.doc(product.id).set(product.toMap());
  }

  // ==========================
  // UPDATE PRODUCT
  // ==========================
  Future<void> updateProduct(ProductModel product) async {
    await _products.doc(product.id).update(product.toMap());
  }

  // ==========================
  // DELETE PRODUCT
  // ==========================
  Future<void> deleteProduct(String id) async {
    await _products.doc(id).delete();
  }
}
