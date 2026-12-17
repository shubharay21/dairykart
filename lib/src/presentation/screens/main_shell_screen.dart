import 'package:material_ui/material_ui.dart';

import '../../state/auth_controller.dart';
import '../../state/cart_controller.dart';
import '../../state/orders_controller.dart';
import '../../state/wishlist_controller.dart';
import 'orders_screen.dart';
import 'profile_screen.dart';
import 'shop_home_screen.dart';
import 'wishlist_screen.dart';

const Color _flipkartBlue = Color(0xFF2874F0);

/// Bottom-navigation shell connecting Home, Wishlist, Orders, and Account.
class MainShellScreen extends StatefulWidget {
  const MainShellScreen({
    super.key,
    required this.auth,
    required this.cart,
    required this.wishlist,
    required this.orders,
  });

  final AuthController auth;
  final CartController cart;
  final WishlistController wishlist;
  final OrdersController orders;

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final user = widget.auth.currentUser;
    final deliveryAddress = user != null
        ? '${user.address}, ${user.pincode}'
        : 'Kolkata - 700001';

    final pages = [
      ShopHomeScreen(
        auth: widget.auth,
        cart: widget.cart,
        wishlist: widget.wishlist,
        orders: widget.orders,
      ),
      WishlistScreen(
        wishlist: widget.wishlist,
        cart: widget.cart,
        orders: widget.orders,
        deliveryAddress: deliveryAddress,
      ),
      OrdersScreen(ordersController: widget.orders),
      ProfileScreen(
        auth: widget.auth,
        orders: widget.orders,
        wishlist: widget.wishlist,
        onOpenOrders: () => setState(() => _currentIndex = 2),
        onOpenWishlist: () => setState(() => _currentIndex = 1),
      ),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        indicatorColor: _flipkartBlue.withValues(alpha: 0.14),
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: _flipkartBlue),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_outline),
            selectedIcon: Icon(Icons.favorite, color: _flipkartBlue),
            label: 'Wishlist',
          ),
          NavigationDestination(
            icon: Icon(Icons.inventory_2_outlined),
            selectedIcon: Icon(Icons.inventory_2, color: _flipkartBlue),
            label: 'Orders',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: _flipkartBlue),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}
