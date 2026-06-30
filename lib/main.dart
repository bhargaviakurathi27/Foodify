import 'profile_screen.dart';
import 'cart_screen.dart';
import 'menu_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'cart_provider.dart';
import 'login_screen.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
  ChangeNotifierProvider(
    create: (_) => CartProvider(),
    child: MyApp(),
  ),
);
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'mis carto',
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}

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

class RestaurantListScreen extends StatelessWidget {
  const RestaurantListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(
      title: Row(
        children: [
          Image.asset('assets/images/logo.jpg', height: 32),
          const SizedBox(width: 8),
          const Text('mis carto'),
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
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: dummyRestaurants.length,
        itemBuilder: (context, index) {
          final restaurant = dummyRestaurants[index];
          return RestaurantCard(restaurant: restaurant);
        },
      ),
    );
  }
}
List<MenuItem> getMenuItems(String restaurantName) {
  switch (restaurantName) {
    case 'Spice Villa':
      return [
        MenuItem(id: 's1', name: 'Chicken Biryani',
            description: 'Aromatic basmati rice with spices',
            price: 220, emoji: '🍛'),
        MenuItem(id: 's2', name: 'Paneer Tikka',
            description: 'Grilled cottage cheese',
            price: 180, emoji: '🧀'),
        MenuItem(id: 's3', name: 'Dal Makhani',
            description: 'Creamy black lentils',
            price: 150, emoji: '🫕'),
      ];
    case 'Burger Hub':
      return [
        MenuItem(id: 'b1', name: 'Classic Burger',
            description: 'Beef patty with lettuce',
            price: 150, emoji: '🍔'),
        MenuItem(id: 'b2', name: 'Cheese Burger',
            description: 'Double cheese loaded',
            price: 180, emoji: '🍔'),
        MenuItem(id: 'b3', name: 'Fries',
            description: 'Crispy golden fries',
            price: 80, emoji: '🍟'),
      ];
    case 'Tandoori Nights':
      return [
        MenuItem(id: 't1', name: 'Tandoori Chicken',
            description: 'Clay oven roasted chicken',
            price: 280, emoji: '🍗'),
        MenuItem(id: 't2', name: 'Garlic Naan',
            description: 'Soft bread with garlic butter',
            price: 60, emoji: '🫓'),
      ];
    default:
      return [
        MenuItem(id: 'd1', name: 'Special Dish',
            description: 'Chef\'s special',
            price: 200, emoji: '🍽️'),
      ];
  }
}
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