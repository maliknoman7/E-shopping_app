// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_riverpod/legacy.dart';

// // Your Data Model
// class CartItem {
//   final String id;
//   final String name;
//   final double price;
//   final String imageUrl;
//   final Color selectedColor;
//   final String selectedSize;
//   final DocumentReference reference;

//   CartItem({required this.id, required this.name, required this.price, 
//             required this.imageUrl, required this.selectedColor, required this.selectedSize, required this.reference});
// }

// // The Notifier (Handles logic and updates state)
// class CartNotifier extends StateNotifier<List<CartItem>> {
//   CartNotifier() : super([]);

//   void addItem(CartItem item) {
//     state = [...state, item];
//   }

//   void removeItem(String id) {
//     state = state.where((item) => item.id != id).toList();
//   }

//   double get subtotal => state.fold(0, (sum, item) => sum + item.price);
//   double get shipping => subtotal * 0.1; // Example: 10% shipping cost
//   double get grandTotal => subtotal + shipping;
// }

// // The Provider (Global access point)
// final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>((ref) {
//   return CartNotifier();
// });
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

// --- The Model ---
class CartItem {
  final String productId;
  
  final String name;
  final double price;
  final int quantity;
  final String imageUrl;
  final Color selectedColor;
  final String selectedSize;
 


  CartItem({
    required this.productId,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.selectedColor,
    required this.selectedSize,
  
  
    this.quantity=1 ,
  });

  factory CartItem.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return CartItem(
      productId: doc.id,
      name: data['name'] ?? '',
      price: (data['price'] ?? 0.0).toDouble(),
      imageUrl: data['imageUrl'] ?? '',
      selectedColor: Color(data['selectedColor'] ?? 0xFFFFFFFF),
      selectedSize: data['selectedSize'] ?? '',
      quantity: (data['quantity'] ?? 1).toInt(),
      //productId: data['productId'] ?? null,
      // reference: doc.reference,
    );
  }

  Map<String, dynamic> toMap() => {
     'productId': productId,
        'name': name,
        'price': price,
        'imageUrl': imageUrl,
        'selectedColor': selectedColor.value,
        'selectedSize': selectedSize,
        'quantity': quantity,
      };
}

// --- The Notifier (Kept your add method) ---
class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super([]);

  // Sync with Firestore
  void setItems(List<CartItem> items) {
    state = items;
  }

  // Kept your add method
  void addItem(CartItem item) {
    state = [...state, item];
  }

  // Remove method
  void removeItem(String id) {
    state = state.where((item) => item.productId != id).toList();
  }

  // double get subtotal => state.fold(0, (sum, item) => sum + item.price);
  double get subtotal => state.fold(0, (sum, item) => sum + (item.price * item.quantity));
  double get shipping => subtotal * 0.1;
  double get grandTotal => subtotal + shipping;

}

// --- The Provider ---
final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>((ref) {
  return CartNotifier();
});