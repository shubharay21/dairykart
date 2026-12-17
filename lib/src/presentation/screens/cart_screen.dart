import 'package:material_ui/material_ui.dart';

import '../../state/cart_controller.dart';
import '../../state/orders_controller.dart';

const Color _flipkartBlue = Color(0xFF2874F0);
const Color _flipkartOrange = Color(0xFFFB641B);

/// Flipkart-style shopping cart with demo coupons, payment selector, and order placement.
class CartScreen extends StatefulWidget {
  const CartScreen({
    super.key,
    required this.cart,
    required this.orders,
    required this.deliveryAddress,
  });

  final CartController cart;
  final OrdersController orders;
  final String deliveryAddress;

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final TextEditingController _couponController = TextEditingController();
  String _paymentMethod = 'UPI / GPay';
  String? _couponMessage;

  @override
  void dispose() {
    _couponController.dispose();
    super.dispose();
  }

  void _applyCoupon() {
    final err = widget.cart.applyCoupon(_couponController.text);
    setState(() {
      _couponMessage = err ?? 'Coupon ${widget.cart.appliedCoupon} applied!';
    });
  }

  void _placeOrder(BuildContext context) {
    final record = widget.orders.placeOrder(
      items: widget.cart.items,
      totalAmount: widget.cart.total,
      paymentMethod: _paymentMethod,
      deliveryAddress: widget.deliveryAddress,
    );
    widget.cart.clear();

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(
          Icons.check_circle,
          color: Color(0xFF388E3C),
          size: 52,
        ),
        title: const Text('Order Confirmed!'),
        content: Text(
          'Order ${record.orderId} for ₹${record.totalAmount.toStringAsFixed(0)} '
          'via ${record.paymentMethod} will arrive tomorrow morning.',
          textAlign: TextAlign.center,
        ),
        actions: [
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: _flipkartBlue),
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
            child: const Text('Continue Shopping'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F3F6),
      appBar: AppBar(
        backgroundColor: _flipkartBlue,
        foregroundColor: Colors.white,
        title: const Text('My Cart'),
        actions: [
          ListenableBuilder(
            listenable: widget.cart,
            builder: (context, _) {
              if (widget.cart.items.isEmpty) return const SizedBox.shrink();
              return TextButton(
                onPressed: widget.cart.clear,
                child: const Text(
                  'Clear',
                  style: TextStyle(color: Colors.white),
                ),
              );
            },
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: widget.cart,
        builder: (context, _) {
          if (widget.cart.items.isEmpty) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 72,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Your cart is empty!',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Add Cow Milk, Ghee, Butter, or Paneer to get started.',
                    style: TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(12),
                  children: [
                    // Delivery address card
                    Card(
                      color: Colors.white,
                      elevation: 0.5,
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        leading: const Icon(
                          Icons.location_on,
                          color: _flipkartBlue,
                        ),
                        title: const Text(
                          'Deliver to:',
                          style: TextStyle(fontSize: 12, color: Colors.black54),
                        ),
                        subtitle: Text(
                          widget.deliveryAddress,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ),

                    // Cart items
                    ...widget.cart.items.map((item) {
                      final product = item.product;
                      return Card(
                        color: Colors.white,
                        elevation: 0.5,
                        margin: const EdgeInsets.only(bottom: 10),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: SizedBox(
                                  width: 60,
                                  height: 60,
                                  child: Image.asset(
                                    product.imageAsset,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, _, _) => Icon(
                                      product.category.icon,
                                      color: product.accentColor,
                                      size: 32,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${product.title} (${product.packSize})',
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        Text(
                                          '₹${product.price.toStringAsFixed(0)}',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        if (product.discountPercent > 0)
                                          Text(
                                            '₹${product.mrp.toStringAsFixed(0)}',
                                            style: const TextStyle(
                                              decoration:
                                                  TextDecoration.lineThrough,
                                              color: Colors.grey,
                                              fontSize: 12,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    onPressed: () =>
                                        widget.cart.decrement(product.id),
                                    icon: const Icon(
                                      Icons.remove_circle_outline,
                                    ),
                                    visualDensity: VisualDensity.compact,
                                  ),
                                  Text(
                                    '${item.quantity}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () =>
                                        widget.cart.increment(product.id),
                                    icon: const Icon(Icons.add_circle_outline),
                                    visualDensity: VisualDensity.compact,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }),

                    // Promo coupon card
                    Card(
                      color: Colors.white,
                      elevation: 0.5,
                      margin: const EdgeInsets.only(bottom: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Apply Promo Coupon (FRESH10 or DAIRY50)',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: _couponController,
                                    textCapitalization:
                                        TextCapitalization.characters,
                                    decoration: const InputDecoration(
                                      hintText: 'Enter coupon code',
                                      isDense: true,
                                      border: OutlineInputBorder(),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                FilledButton(
                                  onPressed: _applyCoupon,
                                  style: FilledButton.styleFrom(
                                    backgroundColor: _flipkartBlue,
                                  ),
                                  child: const Text('Apply'),
                                ),
                              ],
                            ),
                            if (_couponMessage != null) ...[
                              const SizedBox(height: 6),
                              Text(
                                _couponMessage!,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: widget.cart.appliedCoupon != null
                                      ? const Color(0xFF388E3C)
                                      : Colors.redAccent,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),

                    // Payment method selector
                    Card(
                      color: Colors.white,
                      elevation: 0.5,
                      margin: const EdgeInsets.only(bottom: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'PAYMENT METHOD',
                              style: TextStyle(
                                color: Colors.black54,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              children: [
                                'UPI / GPay',
                                'Cash on Delivery',
                                'Card',
                              ].map((method) {
                                return ChoiceChip(
                                  label: Text(method),
                                  selected: _paymentMethod == method,
                                  onSelected: (_) =>
                                      setState(() => _paymentMethod = method),
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Price details
                    Card(
                      color: Colors.white,
                      elevation: 0.5,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'PRICE DETAILS',
                              style: TextStyle(
                                color: Colors.black54,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                letterSpacing: 0.5,
                              ),
                            ),
                            const Divider(height: 20),
                            _PriceRow(
                              label: 'Price (${widget.cart.totalItems} items)',
                              value:
                                  '₹${widget.cart.mrpTotal.toStringAsFixed(0)}',
                            ),
                            const SizedBox(height: 8),
                            _PriceRow(
                              label: 'Product Discount',
                              value:
                                  '-₹${widget.cart.productSavings.toStringAsFixed(0)}',
                              valueColor: const Color(0xFF388E3C),
                            ),
                            if (widget.cart.couponDiscount > 0) ...[
                              const SizedBox(height: 8),
                              _PriceRow(
                                label:
                                    'Coupon (${widget.cart.appliedCoupon})',
                                value:
                                    '-₹${widget.cart.couponDiscount.toStringAsFixed(0)}',
                                valueColor: const Color(0xFF388E3C),
                              ),
                            ],
                            const SizedBox(height: 8),
                            _PriceRow(
                              label: 'Delivery Charges',
                              value: widget.cart.deliveryFee == 0
                                  ? 'FREE'
                                  : '₹${widget.cart.deliveryFee.toStringAsFixed(0)}',
                              valueColor: widget.cart.deliveryFee == 0
                                  ? const Color(0xFF388E3C)
                                  : null,
                            ),
                            const Divider(height: 22),
                            _PriceRow(
                              label: 'Total Amount',
                              value: '₹${widget.cart.total.toStringAsFixed(0)}',
                              isBold: true,
                            ),
                            if (widget.cart.totalSavings > 0) ...[
                              const SizedBox(height: 10),
                              Text(
                                'You will save ₹${widget.cart.totalSavings.toStringAsFixed(0)} on this order',
                                style: const TextStyle(
                                  color: Color(0xFF388E3C),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                child: SafeArea(
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '₹${widget.cart.total.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(
                            'Total payable',
                            style: TextStyle(
                              fontSize: 11,
                              color: _flipkartBlue,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      FilledButton(
                        onPressed: () => _placeOrder(context),
                        style: FilledButton.styleFrom(
                          backgroundColor: _flipkartOrange,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 28,
                            vertical: 14,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        child: const Text(
                          'PLACE ORDER',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({
    required this.label,
    required this.value,
    this.valueColor,
    this.isBold = false,
  });

  final String label;
  final String value;
  final Color? valueColor;
  final bool isBold;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: isBold ? 16 : 14,
      fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text(
          value,
          style: style.copyWith(
            color: valueColor,
            fontWeight: valueColor != null || isBold
                ? FontWeight.bold
                : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}
