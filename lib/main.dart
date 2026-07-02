import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'seed_data.dart';
import 'screens/profile_screen.dart';
import 'screens/menu_screen.dart';
import 'screens/category_menu_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'provider/cart_provider.dart';
import 'screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Connect to the Firestore emulator BEFORE any reads/writes
  FirebaseFirestore.instance.useFirestoreEmulator('10.0.2.2', 8080);

  runApp(
    ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Foodify',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFFFF5722),
        scaffoldBackgroundColor: const Color(0xFFFAFAFA),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF5722),
          primary: const Color(0xFFFF5722),
        ),
        textTheme: GoogleFonts.poppinsTextTheme(),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFF5722),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          shadowColor: Colors.black.withValues(alpha: 0.08),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF5722),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

// ----------------- MODELS -----------------

class Restaurant {
  final String name;
  final String cuisine;
  final String imageUrl;
  final double rating;
  final String deliveryTime;

  const Restaurant({
    required this.name,
    required this.cuisine,
    required this.imageUrl,
    required this.rating,
    required this.deliveryTime,
  });
}

class CategoryStyle {
  final IconData icon;
  final Color bgColor;

  const CategoryStyle({required this.icon, required this.bgColor});
}

const Map<String, CategoryStyle> categoryStyles = {
  'All': CategoryStyle(icon: Icons.restaurant_menu, bgColor: Color(0xFFF0F0F0)),
  'Pizza': CategoryStyle(icon: Icons.local_pizza, bgColor: Color(0xFFFCE4DC)),
  'Burger': CategoryStyle(icon: Icons.lunch_dining, bgColor: Color(0xFFFCEBC9)),
  'Biryani': CategoryStyle(icon: Icons.rice_bowl, bgColor: Color(0xFFE3F0D9)),
  'Chinese': CategoryStyle(icon: Icons.ramen_dining, bgColor: Color(0xFFFCDCE0)),
  'Desserts': CategoryStyle(icon: Icons.icecream, bgColor: Color(0xFFFADDE6)),
  'Beverages': CategoryStyle(icon: Icons.local_cafe, bgColor: Color(0xFFE2E1F5)),
  'Starters': CategoryStyle(icon: Icons.tapas, bgColor: Color(0xFFFFE8CC)),
  'Main Course': CategoryStyle(icon: Icons.dinner_dining, bgColor: Color(0xFFE3F0D9)),
};

CategoryStyle styleFor(String category) =>
    categoryStyles[category] ?? const CategoryStyle(icon: Icons.fastfood, bgColor: Color(0xFFEFEFEF));

// ----------------- DUMMY DATA -----------------

final List<Restaurant> dummyRestaurants = [
  const Restaurant(
    name: 'Spice Villa',
    cuisine: 'Indian, Biryani',
    imageUrl: 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=400&h=250&fit=crop',
    rating: 4.5,
    deliveryTime: '25-30 min',
  ),
  const Restaurant(
    name: 'Pizza Corner',
    cuisine: 'Italian, Pizza',
    imageUrl: 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=400&h=250&fit=crop',
    rating: 4.2,
    deliveryTime: '20-25 min',
  ),
  const Restaurant(
    name: 'Dragon Wok',
    cuisine: 'Chinese, Noodles',
    imageUrl: 'https://images.unsplash.com/photo-1585032226651-759b368d7246?w=400&h=250&fit=crop',
    rating: 4.6,
    deliveryTime: '30-35 min',
  ),
  const Restaurant(
    name: 'Burger Hub',
    cuisine: 'American, Burgers',
    imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400&h=250&fit=crop',
    rating: 4.0,
    deliveryTime: '15-20 min',
  ),
  const Restaurant(
    name: 'Tandoori Nights',
    cuisine: 'Indian, Grill',
    imageUrl: 'https://images.unsplash.com/photo-1599487488170-d11ec9c172f0?w=400&h=250&fit=crop',
    rating: 4.7,
    deliveryTime: '35-40 min',
  ),
  const Restaurant(
    name: 'Sushi Stop',
    cuisine: 'Japanese, Sushi',
    imageUrl: 'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?w=400&h=250&fit=crop',
    rating: 4.4,
    deliveryTime: '25-30 min',
  ),
];

List<MenuItem> getMenuItems(String restaurantName) {
  switch (restaurantName) {
    case 'Spice Villa':
      return [
        MenuItem(id: 's1', name: 'Chicken Biryani', description: 'Aromatic basmati rice with spices', price: 220, emoji: 'ðŸ›', category: 'Main Course', imageUrl: 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=300&h=300&fit=crop'),
        MenuItem(id: 's2', name: 'Paneer Tikka', description: 'Grilled cottage cheese', price: 180, emoji: 'ðŸ§€', category: 'Starters', imageUrl: 'https://images.unsplash.com/photo-1567188040759-fb8a883dc6d8?w=300&h=300&fit=crop'),
        MenuItem(id: 's3', name: 'Dal Makhani', description: 'Creamy black lentils', price: 150, emoji: 'ðŸ²', category: 'Main Course', imageUrl: 'https://images.unsplash.com/photo-1546833999-b9f581a1996d?w=300&h=300&fit=crop'),
        MenuItem(id: 's4', name: 'Butter Naan', description: 'Soft buttery flatbread', price: 50, emoji: 'ðŸ«“', category: 'Starters', imageUrl: 'https://images.unsplash.com/photo-1601050690597-df0568f70950?w=300&h=300&fit=crop'),
        MenuItem(id: 's5', name: 'Gulab Jamun', description: 'Sweet milk dumplings in syrup', price: 90, emoji: 'ðŸ®', category: 'Desserts', imageUrl: 'https://images.unsplash.com/photo-1606471191009-63994c53433b?w=300&h=300&fit=crop'),
        MenuItem(id: 's6', name: 'Mutton Curry', description: 'Rich spiced mutton gravy', price: 320, emoji: 'ðŸ–', category: 'Main Course', imageUrl: 'https://images.unsplash.com/photo-1631452180539-96aca7d48617?w=300&h=300&fit=crop'),
        MenuItem(id: 's7', name: 'Masala Chai', description: 'Spiced Indian tea', price: 40, emoji: 'ðŸµ', category: 'Beverages', imageUrl: 'https://images.unsplash.com/photo-1597318181409-cf64d0b5d8a2?w=300&h=300&fit=crop'),
      ];

    case 'Burger Hub':
      return [
        MenuItem(id: 'b1', name: 'Classic Burger', description: 'Beef patty with lettuce', price: 150, emoji: 'ðŸ”', category: 'Burger', imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=300&h=300&fit=crop'),
        MenuItem(id: 'b2', name: 'Cheese Burger', description: 'Double cheese loaded', price: 180, emoji: 'ðŸ”', category: 'Burger', imageUrl: 'https://images.unsplash.com/photo-1551782450-a2132b4ba21d?w=300&h=300&fit=crop'),
        MenuItem(id: 'b3', name: 'Fries', description: 'Crispy golden fries', price: 80, emoji: 'ðŸŸ', category: 'Starters', imageUrl: 'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=300&h=300&fit=crop'),
        MenuItem(id: 'b4', name: 'Chicken Wings', description: 'Spicy grilled wings', price: 200, emoji: 'ðŸ—', category: 'Starters', imageUrl: 'https://images.unsplash.com/photo-1608039858788-b0fe1a4b58f7?w=300&h=300&fit=crop'),
        MenuItem(id: 'b5', name: 'Chocolate Shake', description: 'Thick chocolate milkshake', price: 120, emoji: 'ðŸ¥¤', category: 'Beverages', imageUrl: 'https://images.unsplash.com/photo-1577805947697-89e18249d767?w=300&h=300&fit=crop'),
        MenuItem(id: 'b6', name: 'Onion Rings', description: 'Crispy battered onion rings', price: 90, emoji: 'ðŸ§…', category: 'Starters', imageUrl: 'https://images.unsplash.com/photo-1639024471283-03518883512d?w=300&h=300&fit=crop'),
        MenuItem(id: 'b7', name: 'Veggie Burger', description: 'Grilled veg patty with greens', price: 140, emoji: 'ðŸ¥¬', category: 'Burger', imageUrl: 'https://images.unsplash.com/photo-1525059696034-4967a729002e?w=300&h=300&fit=crop'),
        MenuItem(id: 'b8', name: 'Brownie Sundae', description: 'Warm brownie with ice cream', price: 150, emoji: 'ðŸ«', category: 'Desserts', imageUrl: 'https://images.unsplash.com/photo-1606312619070-d48b4c652a52?w=300&h=300&fit=crop'),
      ];

    case 'Tandoori Nights':
      return [
        MenuItem(id: 't1', name: 'Tandoori Chicken', description: 'Clay oven roasted chicken', price: 280, emoji: 'ðŸ—', category: 'Main Course', imageUrl: 'https://images.unsplash.com/photo-1599487488170-d11ec9c172f0?w=300&h=300&fit=crop'),
        MenuItem(id: 't2', name: 'Garlic Naan', description: 'Soft bread with garlic butter', price: 60, emoji: 'ðŸ«“', category: 'Starters', imageUrl: 'https://images.unsplash.com/photo-1601050690597-df0568f70950?w=300&h=300&fit=crop'),
        MenuItem(id: 't3', name: 'Seekh Kebab', description: 'Minced meat skewers', price: 220, emoji: 'ðŸ¢', category: 'Starters', imageUrl: 'https://images.unsplash.com/photo-1606728035253-49e8a23146de?w=300&h=300&fit=crop'),
        MenuItem(id: 't4', name: 'Paneer Tikka Masala', description: 'Cottage cheese in rich gravy', price: 200, emoji: 'ðŸ§€', category: 'Main Course', imageUrl: 'https://images.unsplash.com/photo-1631452180519-c014fe946bc7?w=300&h=300&fit=crop'),
        MenuItem(id: 't5', name: 'Jeera Rice', description: 'Cumin flavored basmati rice', price: 130, emoji: 'ðŸš', category: 'Main Course', imageUrl: 'https://images.unsplash.com/photo-1596797038530-2c107229654b?w=300&h=300&fit=crop'),
        MenuItem(id: 't6', name: 'Lassi', description: 'Sweet yogurt drink', price: 70, emoji: 'ðŸ¥›', category: 'Beverages', imageUrl: 'https://images.unsplash.com/photo-1571115177098-24ec42ed204d?w=300&h=300&fit=crop'),
      ];

    case 'Pizza Corner':
      return [
        MenuItem(id: 'p1', name: 'Margherita Pizza', description: 'Classic cheese and tomato', price: 220, emoji: 'ðŸ•', category: 'Pizza', imageUrl: 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=300&h=300&fit=crop'),
        MenuItem(id: 'p2', name: 'Pepperoni Pizza', description: 'Loaded with pepperoni', price: 280, emoji: 'ðŸ•', category: 'Pizza', imageUrl: 'https://images.unsplash.com/photo-1628840042765-356cda07504e?w=300&h=300&fit=crop'),
        MenuItem(id: 'p3', name: 'Garlic Bread', description: 'Toasted with garlic butter', price: 90, emoji: 'ðŸž', category: 'Starters', imageUrl: 'https://images.unsplash.com/photo-1573140401552-3fab0b24427f?w=300&h=300&fit=crop'),
        MenuItem(id: 'p4', name: 'Veggie Supreme Pizza', description: 'Loaded with fresh vegetables', price: 260, emoji: 'ðŸ•', category: 'Pizza', imageUrl: 'https://images.unsplash.com/photo-1571066811602-716837d681de?w=300&h=300&fit=crop'),
        MenuItem(id: 'p5', name: 'Pasta Alfredo', description: 'Creamy white sauce pasta', price: 210, emoji: 'ðŸ', category: 'Main Course', imageUrl: 'https://images.unsplash.com/photo-1645112411341-6c4fd023714a?w=300&h=300&fit=crop'),
        MenuItem(id: 'p6', name: 'Tiramisu', description: 'Classic Italian dessert', price: 160, emoji: 'ðŸ°', category: 'Desserts', imageUrl: 'https://images.unsplash.com/photo-1571877227200-a0d98ea607e9?w=300&h=300&fit=crop'),
      ];

    case 'Dragon Wok':
      return [
        MenuItem(id: 'dw1', name: 'Veg Noodles', description: 'Stir-fried noodles with vegetables', price: 160, emoji: 'ðŸœ', category: 'Main Course', imageUrl: 'https://images.unsplash.com/photo-1585032226651-759b368d7246?w=300&h=300&fit=crop'),
        MenuItem(id: 'dw2', name: 'Spring Rolls', description: 'Crispy vegetable rolls', price: 120, emoji: 'ðŸ¥Ÿ', category: 'Starters', imageUrl: 'https://images.unsplash.com/photo-1606851091851-e8c8c0fca5ba?w=300&h=300&fit=crop'),
        MenuItem(id: 'dw3', name: 'Manchurian', description: 'Fried veg balls in tangy sauce', price: 180, emoji: 'ðŸ¥˜', category: 'Main Course', imageUrl: 'https://images.unsplash.com/photo-1626804475297-41608ea09aeb?w=300&h=300&fit=crop'),
        MenuItem(id: 'dw4', name: 'Fried Rice', description: 'Wok-tossed rice with vegetables', price: 170, emoji: 'ðŸš', category: 'Main Course', imageUrl: 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=300&h=300&fit=crop'),
        MenuItem(id: 'dw5', name: 'Hot and Sour Soup', description: 'Spicy tangy Chinese soup', price: 100, emoji: 'ðŸ²', category: 'Starters', imageUrl: 'https://images.unsplash.com/photo-1547592180-85f173990554?w=300&h=300&fit=crop'),
        MenuItem(id: 'dw6', name: 'Chilli Paneer', description: 'Spicy cottage cheese stir fry', price: 190, emoji: 'ðŸŒ¶ï¸', category: 'Main Course', imageUrl: 'https://images.unsplash.com/photo-1606491956689-2ea866880c84?w=300&h=300&fit=crop'),
      ];

    case 'Sushi Stop':
      return [
        MenuItem(id: 'ss1', name: 'California Roll', description: 'Crab, avocado and cucumber', price: 260, emoji: 'ðŸ£', category: 'Main Course', imageUrl: 'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?w=300&h=300&fit=crop'),
        MenuItem(id: 'ss2', name: 'Miso Soup', description: 'Traditional Japanese soup', price: 90, emoji: 'ðŸ²', category: 'Starters', imageUrl: 'https://images.unsplash.com/photo-1607301406259-dfb186e15de8?w=300&h=300&fit=crop'),
        MenuItem(id: 'ss3', name: 'Salmon Nigiri', description: 'Fresh salmon over rice', price: 320, emoji: 'ðŸ£', category: 'Main Course', imageUrl: 'https://images.unsplash.com/photo-1648393863813-a83de9c98c33?w=300&h=300&fit=crop'),
        MenuItem(id: 'ss4', name: 'Edamame', description: 'Steamed and salted soybeans', price: 110, emoji: 'ðŸ«›', category: 'Starters', imageUrl: 'https://images.unsplash.com/photo-1542444459-db63c4a96b73?w=300&h=300&fit=crop'),
        MenuItem(id: 'ss5', name: 'Tempura Udon', description: 'Noodle soup with crispy tempura', price: 280, emoji: 'ðŸœ', category: 'Main Course', imageUrl: 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?w=300&h=300&fit=crop'),
        MenuItem(id: 'ss6', name: 'Mochi Ice Cream', description: 'Sweet rice cake with ice cream', price: 150, emoji: 'ðŸ¡', category: 'Desserts', imageUrl: 'https://images.unsplash.com/photo-1631206753348-db44968fd440?w=300&h=300&fit=crop'),
      ];

    default:
      return [
        MenuItem(id: 'd1', name: 'Special Dish', description: 'Chef\'s special', price: 200, emoji: 'ðŸ½ï¸', category: 'Main Course'),
      ];
  }
}

List<MenuItem> getItemsByCategory(String category) {
  final allItems = <MenuItem>[];
  for (final restaurant in dummyRestaurants) {
    allItems.addAll(getMenuItems(restaurant.name));
  }
  return allItems.where((item) => item.category == category).toList();
}

List<String> getAllCategories() {
  final categories = <String>{};
  for (final restaurant in dummyRestaurants) {
    for (final item in getMenuItems(restaurant.name)) {
      categories.add(item.category);
    }
  }
  return categories.toList();
}

// ----------------- HOME SCREEN -----------------

class RestaurantListScreen extends StatefulWidget {
  const RestaurantListScreen({super.key});

  @override
  State<RestaurantListScreen> createState() => _RestaurantListScreenState();
}

class _RestaurantListScreenState extends State<RestaurantListScreen> {

  final TextEditingController _searchController = TextEditingController();
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset('assets/images/logo.jpg', height: 32),
            const SizedBox(width: 8),
            const Text('Foodify'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            tooltip: 'Profile',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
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
  onChanged: (value) {
    setState(() {
      searchQuery = value;
    });
  },
  decoration: const InputDecoration(
    hintText: 'Search restaurants or dishes',
    prefixIcon: Icon(Icons.search, color: Colors.grey),
    border: InputBorder.none,
    contentPadding: EdgeInsets.symmetric(vertical: 14),
  ),
),
            ),
          ),

          // Promo banner
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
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

          // ----------------- TOP CATEGORIES ROW (PILL/CHIP STYLE) -----------------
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
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await seedFirestore();
          if (!context.mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Seeding done!')),
          );
        },
        child: const Icon(Icons.cloud_upload),
      ),
    );
  }
}

class BannerStat extends StatelessWidget {
  final IconData icon;
  final String label;

  const BannerStat({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.deepOrange, size: 18),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 10)),
      ],
    );
  }
}

// ----------------- RESTAURANT CARD -----------------

class RestaurantCard extends StatelessWidget {
  final Restaurant restaurant;

  const RestaurantCard({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      clipBehavior: Clip.antiAlias,
      elevation: 3,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MenuScreen(
                restaurantName: restaurant.name,
                cuisine: restaurant.cuisine,
                items: getMenuItems(restaurant.name),
              ),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
              child: Image.network(
                restaurant.imageUrl,
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return Container(
                    height: 160,
                    color: Colors.grey[200],
                    child: const Center(child: CircularProgressIndicator()),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 160,
                    color: Colors.grey[300],
                    child: const Icon(Icons.broken_image, size: 40),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, 
                children: [
                  Text(
                    restaurant.name,
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    restaurant.cuisine,
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 18),
                      const SizedBox(width: 4),
                      Text(restaurant.rating.toString()),
                      const SizedBox(width: 16),
                      const Icon(Icons.access_time, size: 18, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(restaurant.deliveryTime),
                    ],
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