import 'package:cafenest_app/models/cart_model.dart';
import 'package:cafenest_app/models/product_model.dart';
import 'package:flutter/material.dart';

class CartService extends ChangeNotifier {
  CartService._();

  static final CartService instance = CartService._();

  final List<CartModel> _items = [];

  List<CartModel> get items => _items;

  // ==========================
  // ADD PRODUCT
  // ==========================
  void addProduct(ProductModel product) {
    final index = _items.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (index != -1) {
      _items[index].quantity++;
    } else {
      _items.add(
        CartModel(product: product),
      );
    }

    notifyListeners();
  }

  // ==========================
  // REMOVE PRODUCT
  // ==========================
  void removeProduct(ProductModel product) {
    _items.removeWhere(
      (item) => item.product.id == product.id,
    );

    notifyListeners();
  }

  // ==========================
  // INCREASE QTY
  // ==========================
  void increase(ProductModel product) {
    final index = _items.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (index != -1) {
      _items[index].quantity++;
      notifyListeners();
    }
  }

  // ==========================
  // DECREASE QTY
  // ==========================
  void decrease(ProductModel product) {
    final index = _items.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (index == -1) return;

    if (_items[index].quantity > 1) {
      _items[index].quantity--;
    } else {
      _items.removeAt(index);
    }

    notifyListeners();
  }

  // ==========================
  // TOTAL PRICE
  // ==========================
  double get totalPrice {
    double total = 0;

    for (final item in _items) {
      total += item.subtotal;
    }

    return total;
  }

  // ==========================
  // TOTAL ITEM
  // ==========================
  int get totalItem {
    int total = 0;

    for (final item in _items) {
      total += item.quantity;
    }

    return total;
  }

  // ==========================
  // CLEAR CART
  // ==========================
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}