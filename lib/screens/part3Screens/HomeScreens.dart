// import 'package:ecommerce_shopping_app/Widgets/product-cardwidget.dart';
// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({Key? key}) : super(key: key);

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   int selectedCategoryIndex = 0;
//   final List<String> categories = ["Trending Now", "All", "New"];
  
//   final List<String> localAssetsPool = [
//     'assets/jacket.png',
//     'assets/shirt.jpg',
//     'assets/sweater.jpg',
//     'assets/jeans.jpg',
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFFCFCFC),
//       // 1. Root SafeArea
//       body: SafeArea(
//         // 2. SingleChildScrollView ensures the whole page scrolls and prevents overflow
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const SizedBox(height: 15),
//                 // --- Custom App Bar Row ---
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.all(10),
//                       decoration: BoxDecoration(
//                         color: Colors.orange.withOpacity(0.08),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: const Icon(Icons.grid_view_rounded, color: Colors.orange, size: 22),
//                     ),
//                     const CircleAvatar(
//                       radius: 22,
//                       backgroundColor: Colors.orange,
//                       child: Icon(Icons.person, color: Colors.white, size: 20),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 25),
//                 const Text("Match Your Style", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
//                 const SizedBox(height: 20),
//                 // --- Search Bar ---
//                 Container(
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(16),
//                     boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
//                   ),
//                   child: const TextField(
//                     decoration: InputDecoration(
//                       hintText: "Search",
//                       prefixIcon: Icon(Icons.search, color: Colors.grey, size: 24),
//                       border: InputBorder.none,
//                       contentPadding: EdgeInsets.symmetric(vertical: 15),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 // --- Category Tabs ---
//                 SizedBox(
//                   height: 40,
//                   child: ListView.builder(
//                     scrollDirection: Axis.horizontal,
//                     itemCount: categories.length,
//                     itemBuilder: (context, index) {
//                       bool isSelected = selectedCategoryIndex == index;
//                       return Padding(
//                         padding: const EdgeInsets.only(right: 12.0),
//                         child: GestureDetector(
//                           onTap: () => setState(() => selectedCategoryIndex = index),
//                           child: Container(
//                             padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
//                             decoration: BoxDecoration(
//                               color: isSelected ? Colors.orange : Colors.grey[200],
//                               borderRadius: BorderRadius.circular(14),
//                             ),
//                             child: Text(categories[index], style: TextStyle(color: isSelected ? Colors.white : Colors.grey[600], fontWeight: FontWeight.bold)),
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//                 const SizedBox(height: 25),
                
//                 // --- Product Grid (No longer using Expanded) ---
//                 StreamBuilder<QuerySnapshot>(
//                   stream: FirebaseFirestore.instance.collection('products').snapshots(),
//                   builder: (context, snapshot) {
//                     if (snapshot.connectionState == ConnectionState.waiting) {
//                       return const Center(child: Padding(padding: EdgeInsets.only(top: 50), child: CircularProgressIndicator(color: Colors.orange)));
//                     }
//                     if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//                       return const Center(child: Text("No products found."));
//                     }

//                     final productDocs = snapshot.data!.docs;

//                     return GridView.builder(
//                       shrinkWrap: true, // IMPORTANT: Allows Grid to size itself
//                       physics: const NeverScrollableScrollPhysics(), // IMPORTANT: Prevents scroll conflict
//                       itemCount: productDocs.length,
//                       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                         crossAxisCount: 2,
//                         childAspectRatio: 0.65, // Adjust for card height
//                         crossAxisSpacing: 16,
//                         mainAxisSpacing: 16,
//                       ),
//                       itemBuilder: (context, index) {
//                         var data = productDocs[index].data() as Map<String, dynamic>;
//                         return ProductCard(
//                           id: productDocs[index].id,
//                           name: data['name'] ?? 'Item',
//                           price: (data['price'] as num?)?.toDouble() ?? 0.0,
//                           imageName: localAssetsPool[index % localAssetsPool.length],
//                           imageUrl: data['imageUrl'],
//                         );
//                       },
//                     );
//                   },
//                 ),
//                 const SizedBox(height: 20), // Bottom padding for smooth scrolling
//               ],
//             ),
//           ),
//         ),
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         type: BottomNavigationBarType.fixed,
//         selectedItemColor: Colors.orange,
//         unselectedItemColor: Colors.grey[400],
//         currentIndex: 0,
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Home"),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
//           BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: "Cart"),
//           BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), label: "Settings"),
//         ],
//       ),
//     );
//   }
// }
import 'package:ecommerce_shopping_app/Widgets/product-cardwidget.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedCategoryIndex = 0;
  final List<String> categories = ["Trending Now", "All", "New"];
  
  final List<String> localAssetsPool = [
    'assets/jacket.png',
    'assets/shirt.jpg',
    'assets/sweater.jpg',
    'assets/jeans.jpg',
  ];

  // Helper method to convert Google Drive share links to Direct Links
  String _getDirectImageUrl(String rawUrl) {
    if (rawUrl.contains('/file/d/')) {
      final fileId = rawUrl.split('/')[5].split('/')[0];
      return 'https://drive.google.com/uc?export=view&id=$fileId';
    }
    return rawUrl;
  }

  @override
  Widget build(BuildContext context) {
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
                // --- App Bar ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.orange.withOpacity(0.08), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.grid_view_rounded, color: Colors.orange, size: 22)),
                    const CircleAvatar(radius: 22, backgroundColor: Colors.orange, child: Icon(Icons.person, color: Colors.white, size: 20)),
                  ],
                ),
                const SizedBox(height: 25),
                const Text("Match Your Style", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                const SizedBox(height: 20),
                // --- Search Bar ---
                Container(decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))]), child: const TextField(decoration: InputDecoration(hintText: "Search", prefixIcon: Icon(Icons.search, color: Colors.grey, size: 24), border: InputBorder.none, contentPadding: EdgeInsets.symmetric(vertical: 15)))),
                const SizedBox(height: 20),
                // --- Categories ---
                SizedBox(
                  height: 40,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.only(right: 12.0),
                      child: GestureDetector(
                        onTap: () => setState(() => selectedCategoryIndex = index),
                        child: Container(padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10), decoration: BoxDecoration(color: selectedCategoryIndex == index ? Colors.orange : Colors.grey[200], borderRadius: BorderRadius.circular(14)), child: Text(categories[index], style: TextStyle(color: selectedCategoryIndex == index ? Colors.white : Colors.grey[600], fontWeight: FontWeight.bold))),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                
                // --- Product Grid ---
                StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance.collection('products').snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator(color: Colors.orange));
                    if (!snapshot.hasData || snapshot.data!.docs.isEmpty) return const Center(child: Text("No products found."));

                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: snapshot.data!.docs.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.65, crossAxisSpacing: 16, mainAxisSpacing: 16),
                      itemBuilder: (context, index) {
                        var data = snapshot.data!.docs[index].data() as Map<String, dynamic>;
                        String rawUrl = data['imageUrl'] ?? '';
                        
                        // Convert to direct link
                        String finalUrl = _getDirectImageUrl(rawUrl);
                        bool isNetwork = finalUrl.startsWith('http');

                        return ProductCard(
                          id: snapshot.data!.docs[index].id,
                          name: data['name'] ?? 'Item',
                          price: (data['price'] as num?)?.toDouble() ?? 0.0,
                          imageName: isNetwork ? finalUrl : localAssetsPool[index % localAssetsPool.length],
                          isNetworkImage: isNetwork,
                        );
                      },
                    );
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.orange,
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), label: "Settings"),
        ],
      ),
    );
  }
}