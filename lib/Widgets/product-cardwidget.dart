import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_shopping_app/screens/part3Screens/detailScreen.dart';
import 'package:flutter/material.dart';


class ProductCard extends StatelessWidget {
  final String id;
  final String name;
  final quantity;
  final double price;
  final String imageName; 
  final bool isNetworkImage; 

  const ProductCard({
    Key? key,
    required this.id,
    required this.quantity,
    required this.name,
    required this.price,
    required this.imageName,
    this.isNetworkImage = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Wrap the entire widget in GestureDetector to enable clicking
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailsScreen(
              productId: id,
              name: name,
              price: price,
              imageUrl: imageName,
              quantity: quantity,
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 1.0,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                child: isNetworkImage
                    ? Image.network(
                        imageName,
                        fit: BoxFit.fitHeight,
                        errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
                      )
                    : Image.asset(
                        imageName,
                        fit: BoxFit.fitHeight,
                        errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported),
                      ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 4),
                    Text("\$${price.toStringAsFixed(2)}", style: TextStyle(color: Colors.orange[700], fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}