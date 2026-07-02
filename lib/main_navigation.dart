import 'package:flutter/material.dart';
import 'main.dart';
import 'screens/profile_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/category_menu_screen.dart';
import 'screens/menu_screen.dart' show MenuItem;

/// Wraps the whole app in a persistent bottom navigation bar with
/// four tabs: Home, Search, Cart, Profile.
///
/// Point your LoginScreen's `onLoginSuccess` (or wherever you currently
/// navigate to RestaurantListScreen) to this widget instead:
///
///   Navigator.pushReplacement(
///     context,
///     MaterialPageRoute(builder: (_) => const MainNavigationScreen()),
///   );
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  // Home tab has no AppBar of its own anymore (the outer Scaffold below
  // doesn't add one either) â€” per the "remove top app bar" request.
  final List<Widget> _tabs = const [
    HomeTabContent(),
    SearchTabContent(),
    CartScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _tabs,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: const Color(0xFFFF5722),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// ----------------- HOME TAB -----------------
// Same content as RestaurantListScreen, but without its own AppBar,
// since the AppBar is removed and replaced by the bottom nav bar.

class HomeTabContent extends StatelessWidget {
  const HomeTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          // Promo banner
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Container(
              height: 140,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  colors: [Color(0xFF2C2C2C), Color(0xFF1A1A1A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    left: 20,
                    top: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Foodify',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Good Food. Good Mood',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.8),
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: const [
                            BannerStat(icon: Icons.restaurant, label: '1000+'),
                            SizedBox(width: 16),
                            BannerStat(icon: Icons.delivery_dining, label: 'Fast'),
                            SizedBox(width: 16),
                            BannerStat(icon: Icons.verified, label: 'Best Offers'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Categories row
          SizedBox(
            height: 48,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              itemCount: getAllCategories().length,
              itemBuilder: (context, index) {
                final category = getAllCategories()[index];
                final style = styleFor(category);
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CategoryMenuScreen(
                            category: category,
                            items: getItemsByCategory(category),
                          ),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: style.bgColor,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(style.icon, size: 18, color: Colors.deepOrange),
                          const SizedBox(width: 6),
                          Text(
                            category,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF333333),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Restaurant list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: dummyRestaurants.length,
              itemBuilder: (context, index) {
                final restaurant = dummyRestaurants[index];
                return RestaurantCard(restaurant: restaurant);
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ----------------- SEARCH TAB -----------------

class SearchTabContent extends StatefulWidget {
  const SearchTabContent({super.key});

  @override
  State<SearchTabContent> createState() => _SearchTabContentState();
}

class _SearchTabContentState extends State<SearchTabContent> {
  final TextEditingController _searchController = TextEditingController();
  String _query = "";

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();

    final matchingRestaurants = q.isEmpty
        ? <Restaurant>[]
        : dummyRestaurants
            .where((r) =>
                r.name.toLowerCase().contains(q) ||
                r.cuisine.toLowerCase().contains(q))
            .toList();

    final matchingItems = q.isEmpty
        ? <MenuItem>[]
        : [
            for (final r in dummyRestaurants) ...getMenuItems(r.name),
          ].where((item) => item.name.toLowerCase().contains(q)).toList();

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TextField(
                controller: _searchController,
                autofocus: true,
                onChanged: (value) => setState(() => _query = value),
                decoration: const InputDecoration(
                  hintText: 'Search restaurants or dishes',
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ),
          Expanded(
            child: q.isEmpty
                ? const Center(
                    child: Text(
                      'Search for restaurants or dishes',
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView(
                    padding: const EdgeInsets.all(12),
                    children: [
                      if (matchingRestaurants.isNotEmpty) ...[
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 6),
                          child: Text('Restaurants',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                        for (final r in matchingRestaurants)
                          RestaurantCard(restaurant: r),
                      ],
                      if (matchingItems.isNotEmpty) ...[
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 6),
                          child: Text('Dishes',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                        for (final item in matchingItems)
                          ListTile(
                            leading: Text(item.emoji,
                                style: const TextStyle(fontSize: 24)),
                            title: Text(item.name),
                            subtitle: Text(item.description),
                            trailing: Text('â‚¹${item.price.toStringAsFixed(0)}'),
                          ),
                      ],
                      if (matchingRestaurants.isEmpty && matchingItems.isEmpty)
                        const Padding(
                          padding: EdgeInsets.only(top: 40),
                          child: Center(
                            child: Text(
                              'No results found',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}