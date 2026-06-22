import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class UpdateProductScreen extends StatefulWidget {
  final QueryDocumentSnapshot product;
  const UpdateProductScreen({Key? key, required this.product}) : super(key: key);

  @override
  State<UpdateProductScreen> createState() => _UpdateProductScreenState();
}

class _UpdateProductScreenState extends State<UpdateProductScreen> {
  late TextEditingController _nameController;
  late TextEditingController _priceController;
  late TextEditingController _imageController;
  String _selectedStatus = 'All';

  @override
  void initState() {
    super.initState();
    // Pre-fill with existing product data
    _nameController = TextEditingController(text: widget.product['name']);
    _priceController = TextEditingController(text: widget.product['price'].toString());
    _imageController = TextEditingController(text: widget.product['imageUrl']);
    _selectedStatus = widget.product['status'] ?? 'All';
  }

 Future<void> _updateProduct() async {
  try {
    // Only update fields that exist in the form
    await FirebaseFirestore.instance.collection('products').doc(widget.product.id).update({
      'name': _nameController.text.trim(),
      'price': double.tryParse(_priceController.text.trim()) ?? 0.0,
      'imageUrl': _imageController.text.trim(),
      // We are NOT touching status, isNew, or isTrending here,
      // so even if they are missing, it won't crash the update.
    });

    if (!mounted) return;
    Navigator.pop(context);
  } catch (e) {
    debugPrint("Update Error: $e");
    // Show a snackbar error here
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Update Product")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: "Name")),
            TextField(controller: _priceController, decoration: const InputDecoration(labelText: "Price")),
            TextField(controller: _imageController, decoration: const InputDecoration(labelText: "Image Link")),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _updateProduct,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              child: const Text("Save Changes", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}