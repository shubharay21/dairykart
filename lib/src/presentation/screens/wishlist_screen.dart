import 'package:material_ui/material_ui.dart';

import '../../data/dairy_catalog.dart';
import '../../state/cart_controller.dart';
import '../../state/orders_controller.dart';
import '../../state/wishlist_controller.dart';
import 'product_detail_screen.dart';

const Color _flipkartBlue = Color(0xFF2874F0);

/// Displays wishlisted dairy products with quick Add to Cart or Remove.
class WishlistScreen extends StatelessWidget {
  const WishlistScreen({
    super.key,
    required this.wishlist,
    required this.cart,
    required this.orders,
    required this.deliveryAddress,
  });

  final WishlistController wishlist;
  final CartController cart;
  final OrdersController orders;
  final String deliveryAddress;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F3F6),
      appBar: AppBar(
        backgroundColor: _flipkartBlue,
        foregroundColor: Colors.white,
        title: const Text('My Wishlist'),
      ),
      body: ListenableBuilder(
        listenable: wishlist,
        builder: (context, _) {
          final items = wishlist.itemsFrom(DairyCatalog.products);
          if (items.isEmpty) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite_border, size: 64, color: Colors.grey),
                  SizedBox(height: 10),
                  Text(
                    'Your wishlist is empty',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Tap the heart icon on any dairy product to save it here.',
                    style: TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final product = items[index];
              return Card(
                color: Colors.white,
                elevation: 0.5,
                child: ListTile(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ProductDetailScreen(
                          product: product,
                          cart: cart,
                          wishlist: wishlist,
                          orders: orders,
                          deliveryAddress: deliveryAddress,
                        ),
                      ),
                    );
                  },
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: SizedBox(
                      width: 52,
                      height: 52,
                      child: Image.asset(
                        product.imageAsset,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Icon(
                          product.category.icon,
                          color: product.accentColor,
                        ),
                      ),
                    ),
                  ),
                  title: Text(
                    '${product.title} (${product.packSize})',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    '₹${product.price.toStringAsFixed(0)}  •  ${product.discountPercent}% off',
                    style: const TextStyle(
                      color: Color(0xFF388E3C),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Move to Cart',
                        icon: const Icon(
                          Icons.add_shopping_cart,
                          color: _flipkartBlue,
                        ),
                        onPressed: () {
                          cart.addToCart(product);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${product.title} added to cart'),
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        tooltip: 'Remove',
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => wishlist.toggle(product.id),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
