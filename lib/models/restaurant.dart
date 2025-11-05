import 'food_item.dart';

class Restaurant {
  final String id;
  final String name;
  final String cuisine;
  final double rating;
  final String image;
  final List<FoodItem> items;

  Restaurant({
    required this.id,
    required this.name,
    required this.cuisine,
    required this.rating,
    required this.image,
    required this.items,
  });
}
