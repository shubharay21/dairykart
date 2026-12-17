import 'package:material_ui/material_ui.dart';

/// Dairy product categories.
enum DairyCategory {
  cowMilk('Cow Milk', Icons.local_drink),
  ghee('Ghee', Icons.water_drop),
  butter('Butter', Icons.bakery_dining),
  paneer('Paneer', Icons.grid_view_rounded);

  const DairyCategory(this.label, this.icon);

  final String label;
  final IconData icon;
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
}
