import 'product.dart';

/// Represents a dairy product and its selected quantity in the cart.
class CartItem {
  const CartItem({
    required this.product,
    required this.quantity,
  });

  final Product product;
  final int quantity;

  double get subtotal => product.price * quantity;
  double get mrpTotal => product.mrp * quantity;
  double get totalSavings => product.savings * quantity;

  CartItem copyWith({Product? product, int? quantity}) {
    return CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }
}
