import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ecommerce_shopping_app/models/product.dart';
import 'package:flutter_riverpod/legacy.dart';

// 1. Fetch data from Firestore
final allProductsProvider = StreamProvider<List<Product>>((ref) {
  return FirebaseFirestore.instance.collection('products').snapshots().map((snapshot) {
    return snapshot.docs.map((doc) {
      final data = doc.data() as Map<String, dynamic>;
      return Product(
        id: doc.id,
        name: data['name'] ?? '',
        price: (data['price'] as num?)?.toDouble() ?? 0.0,
        imageUrl: data['imageUrl'] ?? '',
        // Ensure these keys match exactly what you save in AdminPanel
        isTrending: data['isTrending'] ?? false,
        isNew: data['isNew'] ?? false,
        quantity: (data['quantity'] as num?)?.toInt() ?? 0,
      );
    }).toList();
  });
});

// 2. Holds current search text
final searchQueryProvider = StateProvider<String>((ref) => '');

// 3. Holds the current category index (0: Trending, 1: All, 2: New)
final categoryIndexProvider = StateProvider<int>((ref) => 1);

// 4. Combined Filtering Logic
final filteredProductsProvider = Provider<List<Product>>((ref) {
  final productsAsync = ref.watch(allProductsProvider);
  final query = ref.watch(searchQueryProvider).toLowerCase();
  final index = ref.watch(categoryIndexProvider);

  final products = productsAsync.value ?? [];

  return products.where((product) {
    // Search Filter
    final matchesSearch = product.name.toLowerCase().contains(query);
    
    // Category Filter
    bool matchesCategory = true;
    if (index == 0) {
      matchesCategory = product.isTrending;
    } else if (index == 2) {
      matchesCategory = product.isNew;
    }
    // index 1 is "All", so we don't apply extra filters

    return matchesSearch && matchesCategory;
  }).toList();
});
final isAdminProvider = StateProvider<bool>((ref) => false);
enum AppRole { user, admin }
final userRoleProvider = StateProvider<AppRole>((ref) => AppRole.user);