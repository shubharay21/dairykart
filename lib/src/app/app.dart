import 'package:material_ui/material_ui.dart';

import '../presentation/screens/login_screen.dart';
import '../presentation/screens/main_shell_screen.dart';
import '../state/auth_controller.dart';
import '../state/cart_controller.dart';
import '../state/orders_controller.dart';
import '../state/wishlist_controller.dart';

/// Root application widget for DairyKart (Flipkart-style dairy store).
class DairyKartApp extends StatefulWidget {
  const DairyKartApp({super.key, this.startLoggedIn = false});

  final bool startLoggedIn;

  @override
  State<DairyKartApp> createState() => _DairyKartAppState();
}

class _DairyKartAppState extends State<DairyKartApp> {
  late final AuthController _auth;
  final CartController _cart = CartController();
  final WishlistController _wishlist = WishlistController();
  final OrdersController _orders = OrdersController();

  @override
  void initState() {
    super.initState();
    _auth = AuthController(startLoggedIn: widget.startLoggedIn);
  }

  @override
  void dispose() {
    _auth.dispose();
    _cart.dispose();
    _wishlist.dispose();
    _orders.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DairyKart',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF2874F0),
        useMaterial3: true,
      ),
      home: ListenableBuilder(
        listenable: _auth,
        builder: (context, _) {
          if (!_auth.isLoggedIn) {
            return LoginScreen(auth: _auth);
          }
          return MainShellScreen(
            auth: _auth,
            cart: _cart,
            wishlist: _wishlist,
            orders: _orders,
          );
        },
      ),
    );
  }
}
