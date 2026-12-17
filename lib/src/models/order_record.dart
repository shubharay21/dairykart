import 'cart_item.dart';

/// Order lifecycle status.
enum OrderStatus {
  confirmed('Order Confirmed'),
  outForDelivery('Out for Delivery'),
  delivered('Delivered');

  const OrderStatus(this.label);
  final String label;
}

/// Immutable order record.
class OrderRecord {
  const OrderRecord({
    required this.orderId,
    required this.createdAt,
    required this.items,
    required this.totalAmount,
    required this.paymentMethod,
    required this.deliveryAddress,
    this.status = OrderStatus.confirmed,
  });

  final String orderId;
  final DateTime createdAt;
  final List<CartItem> items;
  final double totalAmount;
  final String paymentMethod;
  final String deliveryAddress;
  final OrderStatus status;
}
