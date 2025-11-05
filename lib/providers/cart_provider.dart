import 'package:flutter/material.dart';
import 'package:food_vibe/models/%20cart_model.dart';
import '../models/food_item.dart';

class CartProvider extends ChangeNotifier {
  final List<CartModel> _cartItems = [];

  List<CartModel> get cartItems => _cartItems;

  /// Add an item to cart
  void addItem(FoodItem item) {
    final index =
        _cartItems.indexWhere((cartItem) => cartItem.item.id == item.id);

    if (index >= 0) {
      _cartItems[index].quantity++;
    } else {
      _cartItems.add(CartModel(item: item));
    }

    notifyListeners();
  }

  /// Remove one quantity
  void removeItem(FoodItem item) {
    final index =
        _cartItems.indexWhere((cartItem) => cartItem.item.id == item.id);

    if (index >= 0) {
      if (_cartItems[index].quantity > 1) {
        _cartItems[index].quantity--;
      } else {
        _cartItems.removeAt(index);
      }
      notifyListeners();
    }
  }

  /// Remove the entire item
  void removeAllOf(FoodItem item) {
    _cartItems.removeWhere((cartItem) => cartItem.item.id == item.id);
    notifyListeners();
  }

  /// Count total items
  int get itemCount =>
      _cartItems.fold(0, (sum, item) => sum + item.quantity);

  /// Calculate total price
  double get totalPrice =>
      _cartItems.fold(0, (sum, item) => sum + item.totalPrice);

  /// Clear everything after checkout
  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }
}
