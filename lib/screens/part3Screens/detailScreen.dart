import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_shopping_app/Views/cartModel.dart';
import 'package:ecommerce_shopping_app/models/product.dart';
import 'package:ecommerce_shopping_app/screens/part3Screens/addToCart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DetailsScreen extends ConsumerStatefulWidget {

  final String name;
  final double price;
  final String imageUrl;
  final  int     quantity;
  final String productId;


  const DetailsScreen({
    Key? key,
    required this.name,
    required this.productId,
    required this.quantity,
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
  int _selectedQuantity=1;
  final List<String> sizes = ["S", "M", "L", "XL"];
  final List<Color> colors = [Colors.grey, Colors.pink, Colors.blue, Colors.brown, Colors.green];

  @override
  Widget build(BuildContext context) {
   
   
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, iconTheme: const IconThemeData(color: Colors.black)),
      body: Column(
        children: [
          // Dynamic Image
          Expanded(child: Image.network(widget.imageUrl, fit: BoxFit.contain, width: double.infinity)),
          
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(widget.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                               
                  ],
                ),

                 Text( "Stock Available: ${widget.quantity}"         ,style: TextStyle(color: Colors.green, fontWeight: FontWeight.w500, fontSize: 16)),
               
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

                const SizedBox(height: 15),
                
       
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
                Row(
  children: [
    IconButton(
      onPressed: () => setState(() { if (_selectedQuantity > 1) _selectedQuantity--; }),
      icon: const Icon(Icons.remove_circle_outline),
    ),
    Text("$_selectedQuantity", style: const TextStyle(fontSize: 18)),
    IconButton(
      onPressed: () => setState(() {
        // Stop the user from picking more than what is in stock
        if (_selectedQuantity < widget.quantity) _selectedQuantity++;
      }),
      icon: const Icon(Icons.add_circle_outline),
    ),
    const Spacer(),
    Text("Available: ${widget.quantity}"),
  ],
),
                const SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                    onPressed: () {
                      ref.read(cartProvider.notifier).addItem(
                        CartItem(
                             productId:widget.productId,
                           
                          name: widget.name,
                          price: widget.price,
                          imageUrl: widget.imageUrl,
                          quantity: _selectedQuantity,
                          selectedColor: selectedColor,
                          selectedSize: selectedSize,
                          // reference: FirebaseFirestore.instance.collection("cart").doc(),
                      ));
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