import 'package:flutter_test/flutter_test.dart';
import 'package:my_first_app/src/data/dairy_catalog.dart';
import 'package:my_first_app/src/state/cart_controller.dart';

void main() {
  group('CartController', () {
    test('calculates subtotal, coupon discount, and free delivery at ₹499+', () {
      final cart = CartController();
      final milk = DairyCatalog.products.first; // price ₹82, mrp ₹95
      final ghee = DairyCatalog.products[3]; // price ₹699, mrp ₹850

      cart.addToCart(milk);
      expect(cart.totalItems, 1);
      expect(cart.subtotal, 82);
      expect(cart.deliveryFee, 40);
      expect(cart.total, 122);

      // DAIRY50 requires ₹300+
      expect(cart.applyCoupon('DAIRY50'), isNotNull);

      cart.addToCart(ghee);
      expect(cart.subtotal, 781);
      expect(cart.deliveryFee, 0);
      expect(cart.applyCoupon('DAIRY50'), isNull);
      expect(cart.couponDiscount, 50);
      expect(cart.total, 731);
    });
  });
}
