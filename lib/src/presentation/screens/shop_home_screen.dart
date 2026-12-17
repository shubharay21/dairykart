import 'package:material_ui/material_ui.dart';

import '../../data/dairy_catalog.dart';
import '../../models/product.dart';
import '../../state/auth_controller.dart';
import '../../state/cart_controller.dart';
import '../../state/orders_controller.dart';
import '../../state/wishlist_controller.dart';
import 'cart_screen.dart';
import 'product_detail_screen.dart';

const Color _flipkartBlue = Color(0xFF2874F0);
const Color _flipkartYellow = Color(0xFFFFE500);
const Color _flipkartOrange = Color(0xFFFB641B);

/// Flipkart-style home screen for Cow Milk, Ghee, Butter, and Paneer.
class ShopHomeScreen extends StatefulWidget {
  const ShopHomeScreen({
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
  State<ShopHomeScreen> createState() => _ShopHomeScreenState();
}

class _ShopHomeScreenState extends State<ShopHomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final PageController _bannerController = PageController();
  DairyCategory? _selectedCategory;
  String _searchQuery = '';
  int _bannerIndex = 0;

  static const List<({String title, String subtitle, List<Color> colors})>
      _banners = [
    (
      title: 'Farm-Fresh A2 Cow Milk',
      subtitle: 'Delivered chilled every morning • Code: FRESH10',
      colors: [Color(0xFF1E3A8A), _flipkartBlue],
    ),
    (
      title: 'Pure Bilona Desi Ghee',
      subtitle: 'Up to 18% OFF • Flat ₹50 OFF with DAIRY50',
      colors: [Color(0xFFB45309), Color(0xFFF59E0B)],
    ),
    (
      title: 'Soft Malai Paneer & Butter',
      subtitle: 'Zero preservatives • Free Delivery ₹499+',
      colors: [Color(0xFF065F46), Color(0xFF10B981)],
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    _bannerController.dispose();
    super.dispose();
  }

  List<Product> get _filteredProducts {
    final q = _searchQuery.trim().toLowerCase();
    return DairyCatalog.products.where((p) {
      final matchesCat =
          _selectedCategory == null || p.category == _selectedCategory;
      final matchesQuery = q.isEmpty ||
          p.title.toLowerCase().contains(q) ||
          p.brand.toLowerCase().contains(q) ||
          p.category.label.toLowerCase().contains(q);
      return matchesCat && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final products = _filteredProducts;
    final user = widget.auth.currentUser;
    final deliveryAddress = user != null
        ? '${user.address}, ${user.pincode}'
        : 'Kolkata - 700001';

    return Scaffold(
      backgroundColor: const Color(0xFFF1F3F6),
      appBar: AppBar(
        backgroundColor: _flipkartBlue,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Row(
          children: [
            Text(
              'DairyKart',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
                fontSize: 21,
              ),
            ),
            SizedBox(width: 6),
            Text(
              'Fresh',
              style: TextStyle(
                color: _flipkartYellow,
                fontWeight: FontWeight.w600,
                fontSize: 13,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
        actions: [
          ListenableBuilder(
            listenable: widget.cart,
            builder: (context, _) {
              final count = widget.cart.totalItems;
              return IconButton(
                tooltip: 'Cart',
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => CartScreen(
                        cart: widget.cart,
                        orders: widget.orders,
                        deliveryAddress: deliveryAddress,
                      ),
                    ),
                  );
                },
                icon: Badge(
                  isLabelVisible: count > 0,
                  backgroundColor: _flipkartOrange,
                  label: Text('$count'),
                  child: const Icon(Icons.shopping_cart),
                ),
              );
            },
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: Column(
        children: [
          // Flipkart-style blue search header + location strip
          Container(
            color: _flipkartBlue,
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: 'Search for Cow Milk, Ghee, Butter, Paneer...',
                    prefixIcon:
                        const Icon(Icons.search, color: Colors.black54),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                    isDense: true,
                  ),
                  onChanged: (value) => setState(() => _searchQuery = value),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on,
                      color: _flipkartYellow,
                      size: 15,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        'Deliver to ${user?.name ?? 'Guest'} - ${user?.pincode ?? '700001'}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Scrollable content: Category strip + Banner + Product Grid
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final cols = constraints.maxWidth >= 900
                    ? 4
                    : constraints.maxWidth >= 600
                        ? 3
                        : 2;
                return CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Container(
                        color: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Row(
                            children: [
                              _CategoryTab(
                                label: 'All',
                                icon: Icons.apps,
                                color: _flipkartBlue,
                                isSelected: _selectedCategory == null,
                                onTap: () =>
                                    setState(() => _selectedCategory = null),
                              ),
                              ...DairyCategory.values.map((cat) {
                                return _CategoryTab(
                                  label: cat.label,
                                  icon: cat.icon,
                                  color: _flipkartBlue,
                                  isSelected: _selectedCategory == cat,
                                  onTap: () =>
                                      setState(() => _selectedCategory = cat),
                                );
                              }),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Column(
                        children: [
                          SizedBox(
                            height: 84,
                            child: PageView.builder(
                              controller: _bannerController,
                              itemCount: _banners.length,
                              onPageChanged: (idx) =>
                                  setState(() => _bannerIndex = idx),
                              itemBuilder: (context, index) {
                                final b = _banners[index];
                                return Container(
                                  margin:
                                      const EdgeInsets.fromLTRB(12, 10, 12, 4),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(colors: b.colors),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.bolt,
                                        color: _flipkartYellow,
                                        size: 26,
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              b.title,
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                            ),
                                            Text(
                                              b.subtitle,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                color: Colors.white70,
                                                fontSize: 11,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children:
                                List.generate(_banners.length, (index) {
                              final active = index == _bannerIndex;
                              return Container(
                                width: active ? 16 : 6,
                                height: 6,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 3,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: active
                                      ? _flipkartBlue
                                      : Colors.black26,
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              );
                            }),
                          ),
                        ],
                      ),
                    ),
                    if (products.isEmpty)
                      const SliverFillRemaining(
                        child: Center(
                          child: Text('No dairy products found.'),
                        ),
                      )
                    else
                      SliverPadding(
                        padding: const EdgeInsets.all(12),
                        sliver: SliverGrid(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: cols,
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                            childAspectRatio: 0.70,
                          ),
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              final product = products[index];
                              return _DairyProductCard(
                                product: product,
                                wishlist: widget.wishlist,
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) => ProductDetailScreen(
                                        product: product,
                                        cart: widget.cart,
                                        wishlist: widget.wishlist,
                                        orders: widget.orders,
                                        deliveryAddress: deliveryAddress,
                                      ),
                                    ),
                                  );
                                },
                                onAdd: () {
                                  widget.cart.addToCart(product);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        '${product.title} added to cart',
                                      ),
                                      duration: const Duration(seconds: 1),
                                    ),
                                  );
                                },
                              );
                            },
                            childCount: products.length,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryTab extends StatelessWidget {
  const _CategoryTab({
    required this.label,
    required this.icon,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isSelected
                    ? color.withValues(alpha: 0.16)
                    : const Color(0xFFF1F5F9),
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? color : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Icon(
                icon,
                color: isSelected ? color : Colors.black54,
                size: 21,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected ? color : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DairyProductCard extends StatelessWidget {
  const _DairyProductCard({
    required this.product,
    required this.wishlist,
    required this.onTap,
    required this.onAdd,
  });

  final Product product;
  final WishlistController wishlist;
  final VoidCallback onTap;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0.5,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                color: product.accentColor.withValues(alpha: 0.08),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Image.asset(
                        product.imageAsset,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Center(
                          child: Icon(
                            product.category.icon,
                            size: 52,
                            color: product.accentColor,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 6,
                      left: 6,
                      child: ListenableBuilder(
                        listenable: wishlist,
                        builder: (context, _) {
                          final fav = wishlist.isWishlisted(product.id);
                          return InkWell(
                            onTap: () => wishlist.toggle(product.id),
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                fav ? Icons.favorite : Icons.favorite_border,
                                size: 16,
                                color: fav ? Colors.pinkAccent : Colors.black45,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: Colors.black12),
                        ),
                        child: Text(
                          product.packSize,
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF388E3C),
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              product.rating.toStringAsFixed(1),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 2),
                            const Icon(
                              Icons.star,
                              color: Colors.white,
                              size: 10,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        '(${product.ratingCount})',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text(
                        '₹${product.price.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(width: 5),
                      if (product.discountPercent > 0) ...[
                        Text(
                          '₹${product.mrp.toStringAsFixed(0)}',
                          style: const TextStyle(
                            decoration: TextDecoration.lineThrough,
                            color: Colors.grey,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${product.discountPercent}% off',
                          style: const TextStyle(
                            color: Color(0xFF388E3C),
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: onAdd,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: _flipkartBlue,
                        side: const BorderSide(color: _flipkartBlue),
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        minimumSize: Size.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      child: const Text(
                        '+ ADD TO CART',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
