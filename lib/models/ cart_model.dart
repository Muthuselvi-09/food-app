import 'food_item.dart';

class CartModel {
  final FoodItem item;
  int quantity;

  CartModel({required this.item, this.quantity = 1});

  double get totalPrice => item.price * quantity;
}
