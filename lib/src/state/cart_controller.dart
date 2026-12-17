import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../models/cart_item.dart';
import '../models/product.dart';

/// Reactive shopping cart controller for DairyKart with promo coupon support.
class CartController extends ChangeNotifier {
  final Map<int, CartItem> _items = {};
  String? _appliedCoupon;

  List<CartItem> get items => List.unmodifiable(_items.values);
  String? get appliedCoupon => _appliedCoupon;

  int get totalItems =>
      _items.values.fold(0, (sum, item) => sum + item.quantity);

  double get mrpTotal =>
      _items.values.fold(0.0, (sum, item) => sum + item.mrpTotal);

  double get subtotal =>
      _items.values.fold(0.0, (sum, item) => sum + item.subtotal);

  double get productSavings =>
      _items.values.fold(0.0, (sum, item) => sum + item.totalSavings);

  double get couponDiscount {
    if (_appliedCoupon == null || _items.isEmpty) return 0.0;
    if (_appliedCoupon == 'FRESH10') {
      return (subtotal * 0.10).roundToDouble();
    }
    if (_appliedCoupon == 'DAIRY50' && subtotal >= 300) {
      return 50.0;
    }
    return 0.0;
  }

  double get totalSavings => productSavings + couponDiscount;

  /// Free delivery on orders ₹499 and above; otherwise ₹40.
  double get deliveryFee =>
      _items.isEmpty ? 0.0 : (subtotal >= 499.0 ? 0.0 : 40.0);

  double get total => math.max(0.0, subtotal - couponDiscount + deliveryFee);

  int quantityOf(int productId) => _items[productId]?.quantity ?? 0;

  /// Applies a demo coupon (`FRESH10` or `DAIRY50`). Returns null on success,
  /// or an error message if invalid.
  String? applyCoupon(String code) {
    final upper = code.trim().toUpperCase();
    if (upper == 'FRESH10') {
      _appliedCoupon = upper;
      notifyListeners();
      return null;
    }
    if (upper == 'DAIRY50') {
      if (subtotal < 300) {
        return 'DAIRY50 requires minimum order of ₹300';
      }
      _appliedCoupon = upper;
      notifyListeners();
      return null;
    }
    return 'Invalid coupon (try FRESH10 or DAIRY50)';
  }

  void removeCoupon() {
    if (_appliedCoupon == null) return;
    _appliedCoupon = null;
    notifyListeners();
  }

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
    if (_items.isEmpty) {
      _appliedCoupon = null;
    }
    notifyListeners();
  }

  void clear() {
    if (_items.isEmpty && _appliedCoupon == null) return;
    _items.clear();
    _appliedCoupon = null;
    notifyListeners();
  }
}
