import 'package:material_ui/material_ui.dart';

import '../models/product.dart';

/// Tracks user's wishlisted dairy products.
class WishlistController extends ChangeNotifier {
  final Set<int> _productIds = {4, 8}; // Pre-seeded demo favorites

  bool isWishlisted(int productId) => _productIds.contains(productId);

  int get count => _productIds.length;

  List<Product> itemsFrom(List<Product> catalog) =>
      catalog.where((p) => _productIds.contains(p.id)).toList();

  void toggle(int productId) {
    if (_productIds.contains(productId)) {
      _productIds.remove(productId);
    } else {
      _productIds.add(productId);
    }
    notifyListeners();
  }
}
