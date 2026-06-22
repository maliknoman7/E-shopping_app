import 'package:cloud_firestore/cloud_firestore.dart';

class Product {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  final bool isTrending; // Must match the field in Firestore
  final bool isNew; 
  final int quantity;     // Must match the field in Firestore

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.isTrending,
    required this.isNew,
    required this.quantity,
  });

  factory Product.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    return Product(
      id: doc.id,
      name: data['name'] ?? '',
      price: (data['price'] as num?)?.toDouble() ?? 0.0,
      imageUrl: data['imageUrl'] ?? '',
      // Ensure these look at the exact keys you saved in Admin Panel
      isTrending: data['isTrending'] ?? false, 
      isNew: data['isNew'] ?? false,
      quantity: (data['quantity'] as num?)?.toInt() ?? 0,
    );
  }
}