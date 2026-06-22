
import 'package:ecommerce_shopping_app/Widgets/product-cardwidget.dart';
import 'package:ecommerce_shopping_app/provider/searchProvider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final List<String> categories = ["Trending Now", "All", "New"];
  final List<String> localAssetsPool = [
    'assets/jacket.png', 'assets/shirt.jpg', 'assets/sweater.jpg', 'assets/jeans.jpg',
  ];

  String _getDirectImageUrl(String rawUrl) {
    if (rawUrl.contains('/file/d/')) {
      final fileId = rawUrl.split('/')[5].split('/')[0];
      return 'https://drive.google.com/uc?export=view&id=$fileId';
    }
    return rawUrl;
  }

  @override
  Widget build(BuildContext context) {
    final filteredProducts = ref.watch(filteredProductsProvider);
    final allProductsAsync = ref.watch(allProductsProvider);
    final selectedCategoryIndex = ref.watch(categoryIndexProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFFCFCFC),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 15),
                // --- Restored App Bar ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.grid_view_rounded, color: Colors.orange, size: 22),
                    ),
                    const CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.orange,
                     
                      backgroundImage: AssetImage('assets/sweater.jpg'), // Optional: Add a profile image
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                const Text("Match Your Style", 
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                const SizedBox(height: 20),
                
                // --- Search Bar ---
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
                  ),
                  child: TextField(
                    onChanged: (value) => ref.read(searchQueryProvider.notifier).state = value,
                    decoration: const InputDecoration(
                      hintText: "Search",
                      prefixIcon: Icon(Icons.search, color: Colors.grey, size: 24),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 15),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                
                // --- Categories ---
                SizedBox(
                  height: 40,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemBuilder: (context, index) => GestureDetector(
                      onTap: () => ref.read(categoryIndexProvider.notifier).state = index,
                      child: Container(
                        margin: const EdgeInsets.only(right: 12),
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                        decoration: BoxDecoration(
                          color: selectedCategoryIndex == index ? Colors.orange : Colors.grey[200],
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(categories[index], 
                            style: TextStyle(color: selectedCategoryIndex == index ? Colors.white : Colors.grey[600], fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                // --- Product Grid ---
                allProductsAsync.when(
                  loading: () => const Center(child: CircularProgressIndicator(color: Colors.orange)),
                  error: (err, _) => Center(child: Text("Error: $err")),
                  data: (_) => GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: filteredProducts.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, childAspectRatio: 0.65, crossAxisSpacing: 16, mainAxisSpacing: 16,
                    ),
                    itemBuilder: (context, index) {
                      final product = filteredProducts[index];
                      String finalUrl = _getDirectImageUrl(product.imageUrl);
                      bool isNetwork = finalUrl.startsWith('http');
                      return ProductCard(
                        id: product.id,
                        quantity: product.quantity,
                        name: product.name,
                        price: product.price,
                        imageName: isNetwork ? finalUrl : localAssetsPool[index % localAssetsPool.length],
                        isNetworkImage: isNetwork,
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}