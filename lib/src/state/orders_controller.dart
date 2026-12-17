import 'package:material_ui/material_ui.dart';

import '../data/dairy_catalog.dart';
import '../models/cart_item.dart';
import '../models/order_record.dart';

/// Manages demo order history and newly placed orders.
class OrdersController extends ChangeNotifier {
  OrdersController() {
    _orders.addAll([
      OrderRecord(
        orderId: 'DK-1042',
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        items: [
          CartItem(product: DairyCatalog.products[0], quantity: 2),
          CartItem(product: DairyCatalog.products[7], quantity: 1),
        ],
        totalAmount: 256,
        paymentMethod: 'UPI / GPay',
        deliveryAddress: '42 Lake Gardens, 700045',
        status: OrderStatus.delivered,
      ),
    ]);
  }

  final List<OrderRecord> _orders = [];

  List<OrderRecord> get orders => List.unmodifiable(_orders);

  OrderRecord placeOrder({
    required List<CartItem> items,
    required double totalAmount,
    required String paymentMethod,
    required String deliveryAddress,
  }) {
    final record = OrderRecord(
      orderId: 'DK-${1043 + _orders.length}',
      createdAt: DateTime.now(),
      items: List<CartItem>.from(items),
      totalAmount: totalAmount,
      paymentMethod: paymentMethod,
      deliveryAddress: deliveryAddress,
      status: OrderStatus.confirmed,
    );
    _orders.insert(0, record);
    notifyListeners();
    return record;
  }
}
