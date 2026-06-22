
// import 'package:ecommerce_shopping_app/Widgets/adminDrawer.dart';
// import 'package:ecommerce_shopping_app/routes/app-routes.dart';
// import 'package:ecommerce_shopping_app/screens/Admin/orderManagemen.dart';
// import 'package:ecommerce_shopping_app/screens/Admin/productManagement.dart';
// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:go_router/go_router.dart';

// enum MenuAction { viewStore }

// class AdminPanelScreen extends StatefulWidget {
//   const AdminPanelScreen({Key? key}) : super(key: key);

//   @override
//   State<AdminPanelScreen> createState() => _AdminPanelScreenState();
// }

// class _AdminPanelScreenState extends State<AdminPanelScreen> {
//   int _selectedIndex = 0;

//   final List<Widget> _screens = [
//     const OrderManagementScreen(), // The file you created previously
//     const ProductManagementScreen(), // The file you created previously
//   ];
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _priceController = TextEditingController();
//   final TextEditingController _imageController = TextEditingController();
  
//   // Status Management
//   final List<String> _statusOptions = ['Trending', 'All', 'New'];
//   String _selectedStatus = 'All'; 
  
//   bool _isLoading = false;

//   String? _getGoogleDriveDirectUrl(String url) {
//     if (url.isEmpty) return null;
//     final regExp = RegExp(r'/file/d/([a-zA-Z0-9_-]+)|id=([a-zA-Z0-9_-]+)');
//     final match = regExp.firstMatch(url);
//     if (match != null) {
//       final id = match.group(1) ?? match.group(2);
//       if (id != null) return 'https://drive.google.com/uc?export=view&id=$id';
//     }
//     return url.startsWith('http') ? url : null;
//   }

//   Future<void> _uploadProductDataToFirestore() async {
//     if (!_formKey.currentState!.validate()) return;

//     setState(() => _isLoading = true);

//     try {
//       double productPrice = double.parse(_priceController.text.trim());
//       String? directImageUrl = _getGoogleDriveDirectUrl(_imageController.text.trim());
      
//       // Map UI status to Boolean flags for efficient filtering
//       bool isTrending = (_selectedStatus == 'Trending');
//       bool isNew = (_selectedStatus == 'New');
      
//       await FirebaseFirestore.instance.collection('products').add({
//         'name': _nameController.text.trim(),
//         'price': productPrice,
//         'imageUrl': directImageUrl ?? '',
//         'status': _selectedStatus,
//         'isTrending': isTrending,
//         'isNew': isNew,
//         'createdAt': Timestamp.now(),
//       });

//       if (!mounted) return;
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Product added successfully!'), backgroundColor: Colors.green),
//       );

//       _nameController.clear();
//       _priceController.clear();
//       _imageController.clear();
//       setState(() => _selectedStatus = 'All');

//     } catch (error) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Failed to add product: $error'), backgroundColor: Colors.red),
//       );
//     } finally {
//       setState(() => _isLoading = false);
//     }
//   }

//   @override
//   void dispose() {
//     _nameController.dispose();
//     _priceController.dispose();
//     _imageController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Admin Management', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//         elevation: 0,
//         actions: [
//           PopupMenuButton<MenuAction>(
//             icon: const Icon(Icons.more_vert_rounded, color: Colors.black87),
//             onSelected: (MenuAction value) {
//               if (value == MenuAction.viewStore) context.go(AppRoutes.homeScreen);
//             },
//             itemBuilder: (BuildContext context) => <PopupMenuEntry<MenuAction>>[
//               const PopupMenuItem<MenuAction>(
//                 value: MenuAction.viewStore,
//                 child: Row(
//                   children: [
//                     Icon(Icons.storefront_outlined, color: Colors.black54, size: 20),
//                     SizedBox(width: 12),
//                     Text('View Store'),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//       drawer: AdminDrawer(
//         onItemSelected: (index) {
//           setState(() {
//             _selectedIndex = index;
//           });
//         },
//       ),
//       body: _isLoading 
//           ? const Center(child: CircularProgressIndicator(color: Colors.orange))
//           : Padding(
//               padding: const EdgeInsets.all(20.0),
//               child: Form(
//                 key: _formKey,
//                 child: SingleChildScrollView(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text("Insert New Product Details", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//                       const SizedBox(height: 25),
//                       TextFormField(
//                         controller: _nameController,
//                         decoration: _inputDecoration("Product Name", Icons.shopping_bag_outlined),
//                         validator: (value) => value!.isEmpty ? 'Please enter product name' : null,
//                       ),
//                       const SizedBox(height: 20),
//                       TextFormField(
//                         controller: _priceController,
//                         keyboardType: const TextInputType.numberWithOptions(decimal: true),
//                         decoration: _inputDecoration("Price (\$)", Icons.attach_money),
//                         validator: (value) => value!.isEmpty ? 'Please enter a price' : null,
//                       ),
//                       const SizedBox(height: 20),
//                       TextFormField(
//                         controller: _imageController,
//                         decoration: _inputDecoration("Google Drive Image Link", Icons.image_outlined),
//                         validator: (value) => value!.isEmpty ? 'Please enter a link' : null,
//                       ),
//                       const SizedBox(height: 20),
//                       // Dropdown for Status
//                       DropdownButtonFormField<String>(
//                         value: _selectedStatus,
//                         decoration: _inputDecoration("Product Status", Icons.filter_list),
//                         items: _statusOptions.map((String status) {
//                           return DropdownMenuItem<String>(
//                             value: status,
//                             child: Text(status),
//                           );
//                         }).toList(),
//                         onChanged: (String? newValue) {
//                           setState(() => _selectedStatus = newValue!);
//                         },
//                       ),
//                       const SizedBox(height: 40),
//                       SizedBox(
//                         width: double.infinity,
//                         height: 55,
//                         child: ElevatedButton(
//                           onPressed: _uploadProductDataToFirestore,
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.orange,
//                             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//                           ),
//                           child: const Text("Add Product to Store", style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//     );
//   }

//   InputDecoration _inputDecoration(String label, IconData icon) {
//     return InputDecoration(
//       labelText: label,
//       prefixIcon: Icon(icon, color: Colors.orange),
//       border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//     );
//   }
// }

// import 'package:ecommerce_shopping_app/Widgets/adminDrawer.dart';
// import 'package:ecommerce_shopping_app/routes/app-routes.dart';
// import 'package:ecommerce_shopping_app/screens/Admin/orderManagemen.dart';
// import 'package:ecommerce_shopping_app/screens/Admin/productManagement.dart';
// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:go_router/go_router.dart';

// enum MenuAction { viewStore }

// class AdminPanelScreen extends StatefulWidget {
//   const AdminPanelScreen({Key? key}) : super(key: key);

//   @override
//   State<AdminPanelScreen> createState() => _AdminPanelScreenState();
// }

// class _AdminPanelScreenState extends State<AdminPanelScreen> {
//   // Default to 0 (Order Management) so it shows up immediately after login
//   int _selectedIndex = 0; 

//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _priceController = TextEditingController();
//   final TextEditingController _imageController = TextEditingController();
//   final List<String> _statusOptions = ['Trending', 'All', 'New'];
//   String _selectedStatus = 'All'; 
//   bool _isLoading = false;

//   // --- Logic remains identical to your original ---
//   String? _getGoogleDriveDirectUrl(String url) {
//     if (url.isEmpty) return null;
//     final regExp = RegExp(r'/file/d/([a-zA-Z0-9_-]+)|id=([a-zA-Z0-9_-]+)');
//     final match = regExp.firstMatch(url);
//     if (match != null) {
//       final id = match.group(1) ?? match.group(2);
//       if (id != null) return 'https://drive.google.com/uc?export=view&id=$id';
//     }
//     return url.startsWith('http') ? url : null;
//   }

//   Future<void> _uploadProductDataToFirestore() async {
//     if (!_formKey.currentState!.validate()) return;
//     setState(() => _isLoading = true);
//     try {
//       double productPrice = double.parse(_priceController.text.trim());
//       String? directImageUrl = _getGoogleDriveDirectUrl(_imageController.text.trim());
//       await FirebaseFirestore.instance.collection('products').add({
//         'name': _nameController.text.trim(),
//         'price': productPrice,
//         'imageUrl': directImageUrl ?? '',
//         'status': _selectedStatus,
//         'isTrending': (_selectedStatus == 'Trending'),
//         'isNew': (_selectedStatus == 'New'),
//         'createdAt': Timestamp.now(),
//       });
//       if (!mounted) return;
//       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Product added successfully!'), backgroundColor: Colors.green));
//       _nameController.clear(); _priceController.clear(); _imageController.clear();
//       setState(() => _selectedStatus = 'All');
//     } catch (error) {
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed: $error'), backgroundColor: Colors.red));
//     } finally {
//       setState(() => _isLoading = false);
//     }
//   }

//   // Helper to get the correct body
//   Widget _getBody() {
//     switch (_selectedIndex) {
//       case 0: return const OrderManagementScreen();
//       case 1: return const ProductManagementScreen();
//       case 2: return _buildAddProductForm();
//       default: return const OrderManagementScreen();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(_selectedIndex == 0 ? "Order Management" : _selectedIndex == 1 ? "Product Management" : "Add Product"),
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//         elevation: 0,
//         actions: [
//           PopupMenuButton<MenuAction>(
//             icon: const Icon(Icons.more_vert_rounded, color: Colors.black87),
//             onSelected: (MenuAction value) {
//               if (value == MenuAction.viewStore) context.go(AppRoutes.homeScreen);
//             },
//             itemBuilder: (context) => [
//               const PopupMenuItem(value: MenuAction.viewStore, child: Text('View Store')),
//             ],
//           ),
//         ],
//       ),
//       drawer: AdminDrawer(onItemSelected: (index) {
//         setState(() => _selectedIndex = index); // Updates the view
//       }),
//       body: _isLoading ? const Center(child: CircularProgressIndicator()) : _getBody(),
//     );
//   }

//   // Your original form kept intact as a method
//   Widget _buildAddProductForm() {
//     return Padding(
//       padding: const EdgeInsets.all(20.0),
//       child: Form(
//         key: _formKey,
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               TextFormField(controller: _nameController, decoration: _inputDecoration("Product Name", Icons.shopping_bag_outlined)),
//               const SizedBox(height: 20),
//               TextFormField(controller: _priceController, decoration: _inputDecoration("Price (\$)", Icons.attach_money)),
//               const SizedBox(height: 20),
//               TextFormField(controller: _imageController, decoration: _inputDecoration("Google Drive Image Link", Icons.image_outlined)),
//               const SizedBox(height: 20),
//               ElevatedButton(onPressed: _uploadProductDataToFirestore, child: const Text("Add Product")),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   InputDecoration _inputDecoration(String label, IconData icon) => InputDecoration(
//       labelText: label, prefixIcon: Icon(icon, color: Colors.orange), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)));
// }
import 'package:ecommerce_shopping_app/Widgets/adminDrawer.dart';
import 'package:ecommerce_shopping_app/routes/app-routes.dart';
import 'package:ecommerce_shopping_app/screens/Admin/orderManagemen.dart';
import 'package:ecommerce_shopping_app/screens/Admin/productManagement.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:go_router/go_router.dart';

enum MenuAction { viewStore }

class AdminPanelScreen extends StatefulWidget {
  const AdminPanelScreen({Key? key}) : super(key: key);

  @override
  State<AdminPanelScreen> createState() => _AdminPanelScreenState();
}

class _AdminPanelScreenState extends State<AdminPanelScreen> {
  int _selectedIndex = 0;

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _imageController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();

  final List<String> _statusOptions = ['Trending', 'All', 'New'];
  String _selectedStatus = 'All';
  bool _isLoading = false;

  // --- Screens List ---
  late final List<Widget> _screens = [
    _buildInsertProductForm(),     // Index 0: Your original form
    const OrderManagementScreen(),  // Index 1
    const ProductManagementScreen(), // Index 2
  ];

  String? _getGoogleDriveDirectUrl(String url) {
    if (url.isEmpty) return null;
    final regExp = RegExp(r'/file/d/([a-zA-Z0-9_-]+)|id=([a-zA-Z0-9_-]+)');
    final match = regExp.firstMatch(url);
    if (match != null) {
      final id = match.group(1) ?? match.group(2);
      if (id != null) return 'https://drive.google.com/uc?export=view&id=$id';
    }
    return url.startsWith('http') ? url : null;
  }

  Future<void> _uploadProductDataToFirestore() async {
    final quantity = int.tryParse(_quantityController.text) ?? 0;
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    try {
      double productPrice = double.parse(_priceController.text.trim());
      String? directImageUrl = _getGoogleDriveDirectUrl(_imageController.text.trim());
      
      await FirebaseFirestore.instance.collection('products').add({
        'name': _nameController.text.trim(),
        'id': FirebaseFirestore.instance.collection('products').doc().id, // Generate a unique ID for the product
        'price': productPrice,
        'imageUrl': directImageUrl ?? '',
        'status': _selectedStatus,
        'isTrending': (_selectedStatus == 'Trending'),
        'isNew': (_selectedStatus == 'New'),
        'quantity': quantity,
        'createdAt': Timestamp.now(),
      });

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Product added successfully!'), backgroundColor: Colors.green),
      );

      _nameController.clear();
      _priceController.clear();
      _imageController.clear();
      setState(() => _selectedStatus = 'All');
    } catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to add product: $error'), backgroundColor: Colors.red),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _imageController.dispose();
    _quantityController.dispose();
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
                child: Row(children: [Icon(Icons.storefront_outlined, color: Colors.black54, size: 20), SizedBox(width: 12), Text('View Store')]),
              ),
            ],
          ),
        ],
      ),
      drawer: AdminDrawer(
  onItemSelected: (index) {
    setState(() {
      _selectedIndex = index; // This changes the screen
    });
  },
),
      body: _isLoading 
          ? const Center(child: CircularProgressIndicator(color: Colors.orange)) 
          : _screens[_selectedIndex],
    );
  }

  Widget _buildInsertProductForm() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Insert New Product Details", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 25),
              TextFormField(controller: _nameController, decoration: _inputDecoration("Product Name", Icons.shopping_bag_outlined), validator: (value) => value!.isEmpty ? 'Please enter product name' : null),
              const SizedBox(height: 20),
              TextFormField(controller: _priceController, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: _inputDecoration("Price (\$)", Icons.attach_money), validator: (value) => value!.isEmpty ? 'Please enter a price' : null),
              const SizedBox(height: 20),
              // Inside _buildInsertProductForm() column:
                TextFormField(
  controller: _quantityController, 
  keyboardType: TextInputType.number, // Ensure numeric keyboard
  decoration: _inputDecoration("Quantity in Stock", Icons.inventory_2_outlined), 
  validator: (value) => value!.isEmpty ? 'Please enter quantity' : null
),
const SizedBox(height: 20), // Add spacing
              TextFormField(controller: _imageController, decoration: _inputDecoration("Google Drive Image Link", Icons.image_outlined), validator: (value) => value!.isEmpty ? 'Please enter a link' : null),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                value: _selectedStatus,
                decoration: _inputDecoration("Product Status", Icons.filter_list),
                items: _statusOptions.map((String status) => DropdownMenuItem<String>(value: status, child: Text(status))).toList(),
                onChanged: (String? newValue) => setState(() => _selectedStatus = newValue!),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity, height: 55,
                child: ElevatedButton(
                  onPressed: _uploadProductDataToFirestore,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                  child: const Text("Add Product to Store", style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) => InputDecoration(
    labelText: label, prefixIcon: Icon(icon, color: Colors.orange), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
  );
}