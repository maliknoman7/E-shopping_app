import 'package:ecommerce_shopping_app/Views/cartModel.dart';
import 'package:ecommerce_shopping_app/screens/part3Screens/addToCart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DetailsScreen extends ConsumerStatefulWidget {
  final String name;
  final double price;
  final String imageUrl;

  const DetailsScreen({
    Key? key,
    required this.name,
    required this.price,
    required this.imageUrl,
  }) : super(key: key);

  @override
  ConsumerState<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends ConsumerState<DetailsScreen> {
  // These track what the user selected
  String selectedSize = "M"; 
  Color selectedColor = Colors.grey;

  final List<String> sizes = ["S", "M", "L", "XL"];
  final List<Color> colors = [Colors.grey, Colors.pink, Colors.blue, Colors.brown, Colors.green];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, iconTheme: const IconThemeData(color: Colors.black)),
      body: Column(
        children: [
          // Dynamic Image
          Expanded(child: Image.network(widget.imageUrl, fit: BoxFit.cover, width: double.infinity)),
          
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(widget.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                    Text("\$${widget.price.toStringAsFixed(2)}", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 20),
                
                // Dynamic Size Selection
                const Text("Size", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Row(
                  children: sizes.map((size) => Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GestureDetector(
                      onTap: () => setState(() => selectedSize = size),
                      child: CircleAvatar(backgroundColor: selectedSize == size ? Colors.orange : Colors.grey[200], child: Text(size)),
                    ),
                  )).toList(),
                ),
                
                // Dynamic Color Selection
                const Text("Color", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Row(
                  children: colors.map((color) => Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GestureDetector(
                      onTap: () => setState(() => selectedColor = color),
                      child: CircleAvatar(
                        backgroundColor: color, 
                        child: selectedColor == color ? const Icon(Icons.check, color: Colors.white) : null
                      ),
                    ),
                  )).toList(),
                ),
                
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                    onPressed: () {
                      ref.read(cartProvider.notifier).addItem(
                        CartItem(
                          id: DateTime.now().toString(),
                          name: widget.name,
                          price: widget.price,
                          imageUrl: widget.imageUrl,
                          selectedColor: selectedColor,
                          selectedSize: selectedSize,
                        ),
                      );
                      Navigator.push(context, MaterialPageRoute(builder: (_) => CartScreen())); 
                    },
                    child: const Text("Add To Cart"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}