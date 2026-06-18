import 'package:ecommerce_shopping_app/routes/app-routes.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:go_router/go_router.dart';

enum MenuAction { viewStore, filter, logout }

class AdminPanelScreen extends StatefulWidget {
  const AdminPanelScreen({Key? key}) : super(key: key);

  @override
  State<AdminPanelScreen> createState() => _AdminPanelScreenState();
}

class _AdminPanelScreenState extends State<AdminPanelScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _imageController = TextEditingController();
  bool _isLoading = false;

  String? _getGoogleDriveDirectUrl(String url) {
    if (url.isEmpty) return null;
    
    // Regex to match file ID from various Google Drive link formats
    final regExp = RegExp(r'/file/d/([a-zA-Z0-9_-]+)|id=([a-zA-Z0-9_-]+)');
    final match = regExp.firstMatch(url);
    
    if (match != null) {
      final id = match.group(1) ?? match.group(2);
      if (id != null) {
        return 'https://lh3.googleusercontent.com/d/$id';
      }
    }
    
    if (url.startsWith('http')) {
      return url;
    }
    return null;
  }

  // 🚀 CLEAN LOGIC: Admin uploads Text, Numbers, and Google Drive URL directly to Firestore
  Future<void> _uploadProductDataToFirestore() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      double productPrice = double.parse(_priceController.text.trim());
      String? directImageUrl = _getGoogleDriveDirectUrl(_imageController.text.trim());
      
      await FirebaseFirestore.instance.collection('products').add({
        'name': _nameController.text.trim(),
        'price': productPrice,
        'imageUrl': directImageUrl ?? '',
        'createdAt': Timestamp.now(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Product added successfully!'), backgroundColor: Colors.green),
      );

      _nameController.clear();
      _priceController.clear();
      _imageController.clear();

    } catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to add product: $error'), backgroundColor: Colors.red),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _imageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Management', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        actions: [
          PopupMenuButton<MenuAction>(
            icon: const Icon(Icons.more_vert_rounded, color: Colors.black87),
            onSelected: (MenuAction value) {
              if (value == MenuAction.viewStore) context.go(AppRoutes.homeScreen);
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<MenuAction>>[
              const PopupMenuItem<MenuAction>(
                value: MenuAction.viewStore,
                child: Row(
                  children: [
                    Icon(Icons.storefront_outlined, color: Colors.black54, size: 20),
                    SizedBox(width: 12),
                    Text('View Store'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: _isLoading 
          ? const Center(child: CircularProgressIndicator(color: Colors.orange))
          : Padding(
              padding: const EdgeInsets.all(20.0),
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Insert New Product Details", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 25),
                      TextFormField(
                        controller: _nameController,
                        decoration: _inputDecoration("Product Name", Icons.shopping_bag_outlined),
                        validator: (value) => value!.isEmpty ? 'Please enter product name' : null,
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: _priceController,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: _inputDecoration("Price (\$)", Icons.attach_money),
                        validator: (value) => value!.isEmpty ? 'Please enter a price' : null,
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: _imageController,
                        decoration: _inputDecoration("Google Drive Image Link", Icons.image_outlined),
                        validator: (value) => value!.isEmpty ? 'Please enter a Google Drive link' : null,
                      ),
                      const SizedBox(height: 40),
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: _uploadProductDataToFirestore,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          ),
                          child: const Text("Add Product to Store", style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: Colors.orange),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}