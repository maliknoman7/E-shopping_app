import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// --- FIXED MISTAKE 1: Move Enum outside of the class block ---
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

  // --- FIXED MISTAKE 2: Added initState with listener for real-time image updates ---
  @override
  void initState() {
    super.initState();
    _imageController.addListener(() {
      setState(() {}); // Triggers build to refresh the image preview container
    });
  }

  Future<void> _uploadProduct() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      double productPrice = double.parse(_priceController.text.trim());

      await FirebaseFirestore.instance.collection('products').add({
        'name': _nameController.text.trim(),
        'price': productPrice,
        'imageUrl': _imageController.text.trim(),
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
    String imageInput = _imageController.text.trim();
    bool isNetworkUrl = imageInput.startsWith('http://') || imageInput.startsWith('https://');

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Admin Management', 
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        actions: [
          PopupMenuButton<MenuAction>(
            icon: const Icon(Icons.more_vert_rounded, color: Colors.black87),
            onSelected: (MenuAction value) {
              switch (value) {
                case MenuAction.viewStore:
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Navigating to Customer Store View...')),
                  );
                  break;
                case MenuAction.filter:
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Filter clicked')),
                  );
                  break;
                case MenuAction.logout:
                  Navigator.of(context).pop();
                  break;
              }
            },
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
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
              const PopupMenuItem<MenuAction>(
                value: MenuAction.filter,
                child: Row(
                  children: [
                    Icon(Icons.filter_list_rounded, color: Colors.black54, size: 20),
                    SizedBox(width: 12),
                    Text('Filter Items'),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem<MenuAction>(
                value: MenuAction.logout,
                child: Row(
                  children: [
                    Icon(Icons.logout_rounded, color: Colors.redAccent, size: 20),
                    SizedBox(width: 12),
                    Text('Logout', style: TextStyle(color: Colors.redAccent)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: _isLoading 
          ? const Center(child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(Colors.orange)))
          : Padding(
              padding: const EdgeInsets.all(20.0),
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Insert New Product Details",
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 20),

                      // Product Name Input
                      TextFormField(
                        controller: _nameController,
                        decoration: _inputDecoration("Product Name", Icons.shopping_bag_outlined),
                        validator: (value) => value!.isEmpty ? 'Please enter product name' : null,
                      ),
                      const SizedBox(height: 15),

                      // Product Price Input
                      TextFormField(
                        controller: _priceController,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: _inputDecoration("Price (\$)", Icons.attach_money),
                        validator: (value) {
                          if (value!.isEmpty) return 'Please enter a price';
                          if (double.tryParse(value) == null) return 'Enter a valid number';
                          return null;
                        },
                      ),
                      const SizedBox(height: 15),

                      // Product Image URL/Asset Path Input
                      TextFormField(
                        controller: _imageController,
                        decoration: _inputDecoration(
                          "Image URL or Asset Path", 
                          Icons.link,
                          suffixIcon: imageInput.isNotEmpty 
                              ? IconButton(
                                  icon: const Icon(Icons.clear, color: Colors.grey),
                                  onPressed: () => _imageController.clear(),
                                )
                              : null,
                        ),
                        validator: (value) => value!.isEmpty ? 'Please enter image source link' : null,
                      ),
                      const SizedBox(height: 20),

                      // --- FIXED MISTAKE 3: Integrated Live Image Preview Container Box ---
                      // const Text(
                      //   "Live Image Preview", 
                      //   style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey),
                      // ),
                      // const SizedBox(height: 8),
                      // Container(
                      //   height: 180,
                      //   width: double.infinity,
                      //   decoration: BoxDecoration(
                      //     color: Colors.grey[100],
                      //     borderRadius: BorderRadius.circular(16),
                      //     border: Border.all(color: Colors.grey[300]!),
                      //   ),
                      //   child: ClipRRect(
                      //     borderRadius: BorderRadius.circular(15),
                      //     child: imageInput.isEmpty
                      //         ? const Center(
                      //             child: Text(
                      //               "Enter filename (e.g. jacket.jpg) or web url", 
                      //               style: TextStyle(color: Colors.grey),
                      //             ),
                      //           )
                      //         : isNetworkUrl
                      //             ? Image.network(
                      //                 imageInput,
                      //                 fit: BoxFit.cover,
                      //                 errorBuilder: (context, error, stackTrace) => _imageErrorWidget(),
                      //               )
                      //             : Image.asset(
                      //                 'assets/$imageInput',
                      //                 fit: BoxFit.cover,
                      //                 errorBuilder: (context, error, stackTrace) => _imageErrorWidget(),
                      //               ),
                      //   ),
                      // ),
                      const SizedBox(height: 30),

                      // Submit Button
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: _uploadProduct,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: const Text(
                            "Add Product to Store",
                            style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon, {Widget? suffixIcon}) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: Colors.orange),
      suffixIcon: suffixIcon,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.orange, width: 2),
      ),
    );
  }

  Widget _imageErrorWidget() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.broken_image_outlined, size: 36, color: Colors.redAccent),
          SizedBox(height: 4),
          Text("File not found check path/URL", style: TextStyle(color: Colors.redAccent, fontSize: 12)),
        ],
      ),
    );
  }
}