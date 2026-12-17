import 'package:flutter_test/flutter_test.dart';
import 'package:my_first_app/src/data/dairy_catalog.dart';
import 'package:my_first_app/src/state/cart_controller.dart';

void main() {
  group('CartController', () {
    test('calculates subtotal, savings, and free delivery at ₹499+', () {
      final cart = CartController();
      final milk = DairyCatalog.products.first; // price ₹82, mrp ₹95
      final ghee = DairyCatalog.products[3]; // price ₹699, mrp ₹850

      cart.addToCart(milk);
      expect(cart.totalItems, 1);
      expect(cart.subtotal, 82);
      expect(cart.deliveryFee, 40);
      expect(cart.total, 122);

      cart.addToCart(ghee);
      expect(cart.totalItems, 2);
      expect(cart.subtotal, 781);
      expect(cart.deliveryFee, 0); // free shipping >= ₹499
      expect(cart.totalSavings, 164); // (95-82) + (850-699) = 13 + 151

      cart.decrement(milk.id);
      expect(cart.quantityOf(milk.id), 0);
      expect(cart.totalItems, 1);
    });
  });
}
