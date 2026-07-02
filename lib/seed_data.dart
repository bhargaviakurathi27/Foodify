import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> seedFirestore() async {
  final db = FirebaseFirestore.instance;

  final restaurants = [
    {
      'name': 'Spice Villa',
      'cuisine': 'Indian, Biryani',
      'imageUrl': 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=400&h=250&fit=crop',
      'rating': 4.5,
      'deliveryTime': '25-30 min',
      'menu': [
        {'name': 'Chicken Biryani', 'description': 'Aromatic basmati rice with spices', 'price': 220, 'imageUrl': 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=300&h=300&fit=crop', 'category': 'Main Course'},
        {'name': 'Paneer Tikka', 'description': 'Grilled cottage cheese', 'price': 180, 'imageUrl': 'https://images.unsplash.com/photo-1567188040759-fb8a883dc6d8?w=300&h=300&fit=crop', 'category': 'Starters'},
        {'name': 'Dal Makhani', 'description': 'Creamy black lentils', 'price': 150, 'imageUrl': 'https://images.unsplash.com/photo-1626132647523-66f3bf3d4a9d?w=300&h=300&fit=crop', 'category': 'Main Course'},
      ],
    },
    {
      'name': 'Burger Hub',
      'cuisine': 'American, Burgers',
      'imageUrl': 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400&h=250&fit=crop',
      'rating': 4.0,
      'deliveryTime': '15-20 min',
      'menu': [
        {'name': 'Classic Burger', 'description': 'Beef patty with lettuce', 'price': 150, 'imageUrl': 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=300&h=300&fit=crop', 'category': 'Burger'},
        {'name': 'Cheese Burger', 'description': 'Double cheese loaded', 'price': 180, 'imageUrl': 'https://images.unsplash.com/photo-1550317138-10000687a72b?w=300&h=300&fit=crop', 'category': 'Burger'},
        {'name': 'Fries', 'description': 'Crispy golden fries', 'price': 80, 'imageUrl': 'https://images.unsplash.com/photo-1576107232684-1279f390859f?w=300&h=300&fit=crop', 'category': 'Starters'},
      ],
    },
    {
      'name': 'Tandoori Nights',
      'cuisine': 'Indian, Grill',
      'imageUrl': 'https://images.unsplash.com/photo-1599487488170-d11ec9c172f0?w=400&h=250&fit=crop',
      'rating': 4.7,
      'deliveryTime': '35-40 min',
      'menu': [
        {'name': 'Tandoori Chicken', 'description': 'Clay oven roasted chicken', 'price': 280, 'imageUrl': 'https://images.unsplash.com/photo-1599487488170-d11ec9c172f0?w=300&h=300&fit=crop', 'category': 'Main Course'},
        {'name': 'Garlic Naan', 'description': 'Soft bread with garlic butter', 'price': 60, 'imageUrl': 'https://images.unsplash.com/photo-1601050690597-df0568f70950?w=300&h=300&fit=crop', 'category': 'Starters'},
      ],
    },
    // add Pizza Corner, Dragon Wok, Sushi Stop similarly...
  ];

  for (final r in restaurants) {
    final menu = r.remove('menu') as List;
    final docRef = await db.collection('restaurants').add(r);
    for (final item in menu) {
      await docRef.collection('menu').add(item);
    }
  }

  final categories = [
    {'name': 'Pizza', 'imageUrl': 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=200&h=200&fit=crop', 'bgColor': '0xFFFCE4DC'},
    {'name': 'Burger', 'imageUrl': 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=200&h=200&fit=crop', 'bgColor': '0xFFFCEBC9'},
    {'name': 'Main Course', 'imageUrl': 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=200&h=200&fit=crop', 'bgColor': '0xFFE3F0D9'},
    {'name': 'Starters', 'imageUrl': 'https://images.unsplash.com/photo-1567188040759-fb8a883dc6d8?w=200&h=200&fit=crop', 'bgColor': '0xFFFFE8CC'},
    {'name': 'Desserts', 'imageUrl': 'https://images.unsplash.com/photo-1551024601-bec78aea704b?w=200&h=200&fit=crop', 'bgColor': '0xFFFADDE6'},
    {'name': 'Beverages', 'imageUrl': 'https://images.unsplash.com/photo-1544145945-f90425340c7e?w=200&h=200&fit=crop', 'bgColor': '0xFFE2E1F5'},
  ];

  for (final c in categories) {
    await db.collection('categories').add(c);
  }

  print('Seeding complete!');
}