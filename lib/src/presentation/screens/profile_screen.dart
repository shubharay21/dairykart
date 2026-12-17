import 'package:material_ui/material_ui.dart';

import '../../state/auth_controller.dart';
import '../../state/orders_controller.dart';
import '../../state/wishlist_controller.dart';

const Color _flipkartBlue = Color(0xFF2874F0);

/// Account & Profile screen with editable address, coupons, and logout.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.auth,
    required this.orders,
    required this.wishlist,
    required this.onOpenOrders,
    required this.onOpenWishlist,
  });

  final AuthController auth;
  final OrdersController orders;
  final WishlistController wishlist;
  final VoidCallback onOpenOrders;
  final VoidCallback onOpenWishlist;

  void _editAddressDialog(BuildContext context) {
    final user = auth.currentUser;
    if (user == null) return;
    final addrCtrl = TextEditingController(text: user.address);
    final pinCtrl = TextEditingController(text: user.pincode);

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Update Delivery Address'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: addrCtrl,
              decoration: const InputDecoration(
                labelText: 'Street / Locality',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: pinCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Pincode',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              auth.updateAddress(addrCtrl.text, pinCtrl.text);
              Navigator.of(context).pop();
            },
            child: const Text('Save'),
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
        title: const Text('My Account'),
      ),
      body: ListenableBuilder(
        listenable: auth,
        builder: (context, _) {
          final user = auth.currentUser;
          if (user == null) return const SizedBox.shrink();

          return ListView(
            padding: const EdgeInsets.all(14),
            children: [
              Card(
                color: Colors.white,
                elevation: 0.5,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: _flipkartBlue.withValues(alpha: 0.14),
                        child: Text(
                          user.name[0].toUpperCase(),
                          style: const TextStyle(
                            color: _flipkartBlue,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user.name,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              user.email,
                              style: const TextStyle(color: Colors.black54),
                            ),
                            Text(
                              user.phone,
                              style: const TextStyle(
                                color: Colors.black54,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Card(
                color: Colors.white,
                elevation: 0.5,
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(
                        Icons.inventory_2_outlined,
                        color: _flipkartBlue,
                      ),
                      title: const Text('My Orders'),
                      subtitle: Text('${orders.orders.length} order(s)'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: onOpenOrders,
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(
                        Icons.favorite_outline,
                        color: Colors.pinkAccent,
                      ),
                      title: const Text('My Wishlist'),
                      subtitle: Text('${wishlist.count} saved item(s)'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: onOpenWishlist,
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(
                        Icons.location_on_outlined,
                        color: Colors.green,
                      ),
                      title: const Text('Delivery Address'),
                      subtitle: Text('${user.address} - ${user.pincode}'),
                      trailing: const Text(
                        'Edit',
                        style: TextStyle(
                          color: _flipkartBlue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onTap: () => _editAddressDialog(context),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Card(
                color: Colors.white,
                elevation: 0.5,
                child: ListTile(
                  leading: const Icon(Icons.local_offer_outlined,
                      color: Colors.orange),
                  title: const Text('Available Demo Coupons'),
                  subtitle: const Text(
                    'FRESH10 (10% off) • DAIRY50 (₹50 off on ₹300+)',
                  ),
                ),
              ),
              const SizedBox(height: 18),
              OutlinedButton.icon(
                onPressed: auth.logout,
                icon: const Icon(Icons.logout, color: Colors.redAccent),
                label: const Text(
                  'LOGOUT',
                  style: TextStyle(
                    color: Colors.redAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: const BorderSide(color: Colors.redAccent),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
