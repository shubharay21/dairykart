import 'package:material_ui/material_ui.dart';

/// Dairy product categories.
enum DairyCategory {
  cowMilk('Cow Milk', Icons.local_drink, 'assets/images/cow_milk.png'),
  ghee('Ghee', Icons.water_drop, 'assets/images/cow_ghee.png'),
  butter('Butter', Icons.bakery_dining, 'assets/images/butter.png'),
  paneer('Paneer', Icons.grid_view_rounded, 'assets/images/paneer.png');

  const DairyCategory(this.label, this.icon, this.imageAsset);

  final String label;
  final IconData icon;
  final String imageAsset;
}

/// Immutable dairy product model with MRP, selling price, and pack details.
class Product {
  const Product({
    required this.id,
    required this.title,
    required this.brand,
    required this.category,
    required this.packSize,
    required this.mrp,
    required this.price,
    required this.rating,
    required this.ratingCount,
    required this.description,
    required this.accentColor,
    this.isAssured = true,
    this.stock = 25,
  });

  final int id;
  final String title;
  final String brand;
  final DairyCategory category;
  final String packSize;
  final double mrp;
  final double price;
  final double rating;
  final int ratingCount;
  final String description;
  final Color accentColor;
  final bool isAssured;
  final int stock;

  int get discountPercent =>
      mrp > price ? (((mrp - price) / mrp) * 100).round() : 0;

  double get savings => mrp > price ? mrp - price : 0.0;

  String get imageAsset => category.imageAsset;
}
