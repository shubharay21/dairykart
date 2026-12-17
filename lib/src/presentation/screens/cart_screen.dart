import 'package:material_ui/material_ui.dart';

import '../../state/cart_controller.dart';

const Color _flipkartBlue = Color(0xFF2874F0);
const Color _flipkartOrange = Color(0xFFFB641B);

/// Flipkart-style shopping cart with Price Details and Place Order action.
class CartScreen extends StatelessWidget {
  const CartScreen({super.key, required this.cart});

  final CartController cart;

  void _placeOrder(BuildContext context) {
    final total = cart.total;
    final count = cart.totalItems;
    cart.clear();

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
          'Your fresh dairy order of $count item${count == 1 ? '' : 's'} '
          '(₹${total.toStringAsFixed(0)}) will be delivered tomorrow morning.',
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
            listenable: cart,
            builder: (context, _) {
              if (cart.items.isEmpty) return const SizedBox.shrink();
              return TextButton(
                onPressed: cart.clear,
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
        listenable: cart,
        builder: (context, _) {
          if (cart.items.isEmpty) {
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
                    ...cart.items.map((item) {
                      final product = item.product;
                      return Card(
                        color: Colors.white,
                        elevation: 0.5,
                        margin: const EdgeInsets.only(bottom: 10),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  color: product.accentColor
                                      .withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(
                                  product.category.icon,
                                  color: product.accentColor,
                                  size: 34,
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
                                    onPressed: () => cart.decrement(product.id),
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
                                    onPressed: () => cart.increment(product.id),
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
                    const SizedBox(height: 6),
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
                              label: 'Price (${cart.totalItems} items)',
                              value: '₹${cart.mrpTotal.toStringAsFixed(0)}',
                            ),
                            const SizedBox(height: 8),
                            _PriceRow(
                              label: 'Discount',
                              value:
                                  '-₹${cart.totalSavings.toStringAsFixed(0)}',
                              valueColor: const Color(0xFF388E3C),
                            ),
                            const SizedBox(height: 8),
                            _PriceRow(
                              label: 'Delivery Charges',
                              value: cart.deliveryFee == 0
                                  ? 'FREE'
                                  : '₹${cart.deliveryFee.toStringAsFixed(0)}',
                              valueColor: cart.deliveryFee == 0
                                  ? const Color(0xFF388E3C)
                                  : null,
                            ),
                            const Divider(height: 22),
                            _PriceRow(
                              label: 'Total Amount',
                              value: '₹${cart.total.toStringAsFixed(0)}',
                              isBold: true,
                            ),
                            if (cart.totalSavings > 0) ...[
                              const SizedBox(height: 10),
                              Text(
                                'You will save ₹${cart.totalSavings.toStringAsFixed(0)} on this order',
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
                            '₹${cart.total.toStringAsFixed(0)}',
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
