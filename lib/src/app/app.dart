import 'package:material_ui/material_ui.dart';

import '../presentation/screens/shop_home_screen.dart';
import '../state/cart_controller.dart';

/// Root application widget for DairyKart (Flipkart-style dairy store).
class DairyKartApp extends StatefulWidget {
  const DairyKartApp({super.key});

  @override
  State<DairyKartApp> createState() => _DairyKartAppState();
}

class _DairyKartAppState extends State<DairyKartApp> {
  final CartController _cart = CartController();

  @override
  void dispose() {
    _cart.dispose();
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
      home: ShopHomeScreen(cart: _cart),
    );
  }
}
