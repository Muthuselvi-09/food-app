class FoodItem {
  final String id;
  final String name;
  final String image;
  final double price;
  final String category;

  String description;

  FoodItem({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.category,
  }) : description = '';

 
}
