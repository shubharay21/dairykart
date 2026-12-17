import 'package:material_ui/material_ui.dart';

import '../models/cart_item.dart';
import '../models/product.dart';

/// Reactive shopping cart controller for DairyKart.
class CartController extends ChangeNotifier {
  final Map<int, CartItem> _items = {};

  List<CartItem> get items => List.unmodifiable(_items.values);

  int get totalItems =>
      _items.values.fold(0, (sum, item) => sum + item.quantity);

  double get mrpTotal =>
      _items.values.fold(0.0, (sum, item) => sum + item.mrpTotal);

  double get subtotal =>
      _items.values.fold(0.0, (sum, item) => sum + item.subtotal);

  double get totalSavings =>
      _items.values.fold(0.0, (sum, item) => sum + item.totalSavings);

  /// Free delivery on orders ₹499 and above; otherwise ₹40.
  double get deliveryFee =>
      _items.isEmpty ? 0.0 : (subtotal >= 499.0 ? 0.0 : 40.0);

  double get total => subtotal + deliveryFee;

  int quantityOf(int productId) => _items[productId]?.quantity ?? 0;

  void addToCart(Product product) {
    final existing = _items[product.id];
    if (existing != null) {
      _items[product.id] = existing.copyWith(quantity: existing.quantity + 1);
    } else {
      _items[product.id] = CartItem(product: product, quantity: 1);
    }
    notifyListeners();
  }

  void increment(int productId) {
    final existing = _items[productId];
    if (existing == null) return;
    _items[productId] = existing.copyWith(quantity: existing.quantity + 1);
    notifyListeners();
  }

  void decrement(int productId) {
    final existing = _items[productId];
    if (existing == null) return;
    if (existing.quantity <= 1) {
      _items.remove(productId);
    } else {
      _items[productId] = existing.copyWith(quantity: existing.quantity - 1);
    }
    notifyListeners();
  }

  void clear() {
    if (_items.isEmpty) return;
    _items.clear();
    notifyListeners();
  }
}
