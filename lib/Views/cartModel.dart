import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

// Your Data Model
class CartItem {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  final Color selectedColor;
  final String selectedSize;

  CartItem({required this.id, required this.name, required this.price, 
            required this.imageUrl, required this.selectedColor, required this.selectedSize});
}

// The Notifier (Handles logic and updates state)
class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super([]);

  void addItem(CartItem item) {
    state = [...state, item];
  }

  void removeItem(String id) {
    state = state.where((item) => item.id != id).toList();
  }

  double get subtotal => state.fold(0, (sum, item) => sum + item.price);
  double get shipping => subtotal * 0.1; // Example: 10% shipping cost
  double get grandTotal => subtotal + shipping;
}

// The Provider (Global access point)
final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>((ref) {
  return CartNotifier();
});