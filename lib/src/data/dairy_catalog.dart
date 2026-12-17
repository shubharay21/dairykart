import 'package:material_ui/material_ui.dart';

import '../models/product.dart';

/// Curated catalog of fresh Cow Milk, Ghee, Butter, and Paneer products.
abstract final class DairyCatalog {
  static const List<Product> products = [
    // Cow Milk
    Product(
      id: 1,
      title: 'A2 Desi Gir Cow Fresh Milk',
      brand: 'Gaushala Fresh',
      category: DairyCategory.cowMilk,
      packSize: '1 L',
      mrp: 95,
      price: 82,
      rating: 4.8,
      ratingCount: 1420,
      description:
          '100% pure A2 Gir cow milk collected from grass-fed cows, chilled within 2 hours of milking and delivered farm-fresh without preservatives.',
      accentColor: Color(0xFF1E88E5),
    ),
    Product(
      id: 2,
      title: 'Farm Fresh Toned Cow Milk',
      brand: 'Amulya Dairy',
      category: DairyCategory.cowMilk,
      packSize: '500 ml',
      mrp: 36,
      price: 32,
      rating: 4.6,
      ratingCount: 2890,
      description:
          'Light, creamy, and naturally rich in calcium and protein. Ideal for daily tea, coffee, and smoothies.',
      accentColor: Color(0xFF039BE5),
    ),
    Product(
      id: 3,
      title: 'Organic Full Cream Cow Milk',
      brand: 'Vedic Farms',
      category: DairyCategory.cowMilk,
      packSize: '1 L',
      mrp: 105,
      price: 89,
      rating: 4.7,
      ratingCount: 980,
      description:
          'Certified organic full-cream cow milk with rich malai layer, perfect for homemade curd, kheer, and kids.',
      accentColor: Color(0xFF0277BD),
    ),

    // Ghee
    Product(
      id: 4,
      title: 'Pure Bilona A2 Cow Ghee',
      brand: 'Vedic Farms',
      category: DairyCategory.ghee,
      packSize: '500 ml',
      mrp: 850,
      price: 699,
      rating: 4.9,
      ratingCount: 3150,
      description:
          'Hand-churned using the traditional wooden Bilona method from cultured A2 cow curd. Rich danedar texture and authentic aroma.',
      accentColor: Color(0xFFF59E0B),
    ),
    Product(
      id: 5,
      title: 'Golden Desi Cow Ghee Jar',
      brand: 'Amulya Dairy',
      category: DairyCategory.ghee,
      packSize: '1 L',
      mrp: 1450,
      price: 1199,
      rating: 4.7,
      ratingCount: 1840,
      description:
          'Slow-simmered pure cow ghee packed with fat-soluble vitamins A, D, E, and K. Ideal for daily cooking and festive sweets.',
      accentColor: Color(0xFFD97706),
    ),

    // Butter
    Product(
      id: 6,
      title: 'White Unsalted Cow Butter',
      brand: 'Gaushala Fresh',
      category: DairyCategory.butter,
      packSize: '500 g',
      mrp: 340,
      price: 285,
      rating: 4.6,
      ratingCount: 740,
      description:
          'Freshly churned makkhan-style unsalted cow butter. Smooth, creamy, and ideal for parathas, baking, and sauces.',
      accentColor: Color(0xFFEAB308),
    ),
    Product(
      id: 7,
      title: 'Classic Salted Cow Milk Butter',
      brand: 'CreamyCraft',
      category: DairyCategory.butter,
      packSize: '200 g',
      mrp: 135,
      price: 118,
      rating: 4.5,
      ratingCount: 2110,
      description:
          'Rich, spreadable salted table butter crafted from fresh cow cream with a balanced pinch of sea salt.',
      accentColor: Color(0xFFCA8A04),
    ),

    // Paneer
    Product(
      id: 8,
      title: 'Malai Fresh Cow Milk Paneer',
      brand: 'Gaushala Fresh',
      category: DairyCategory.paneer,
      packSize: '200 g',
      mrp: 110,
      price: 92,
      rating: 4.8,
      ratingCount: 2630,
      description:
          'Ultra-soft, melt-in-mouth malai paneer made daily from pure cow milk. Stays tender in curries and tikkas.',
      accentColor: Color(0xFF10B981),
    ),
    Product(
      id: 9,
      title: 'High-Protein Organic Paneer Block',
      brand: 'Vedic Farms',
      category: DairyCategory.paneer,
      packSize: '400 g',
      mrp: 215,
      price: 179,
      rating: 4.7,
      ratingCount: 1120,
      description:
          'Freshly pressed high-protein paneer block with zero citric acid—naturally coagulated with lemon juice and curd.',
      accentColor: Color(0xFF059669),
    ),
  ];
}
