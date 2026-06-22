// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:ecommerce_shopping_app/screens/Admin/updateProduct.dart';
// import 'package:flutter/material.dart';

// class ProductManagementScreen extends StatelessWidget {
//   const ProductManagementScreen({Key? key}) : super(key: key);

//   Future<void> _deleteProduct(String productId) async {
//     await FirebaseFirestore.instance.collection('products').doc(productId).delete();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: StreamBuilder<QuerySnapshot>(
//         stream: FirebaseFirestore.instance.collection('products').snapshots(),
//         builder: (context, snapshot) {
//           if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

//           return ListView.builder(
//             itemCount: snapshot.data!.docs.length,
//             itemBuilder: (context, index) {
//               var product = snapshot.data!.docs[index];
//               return Card(
//                 margin: const EdgeInsets.all(8),
//                 child: ListTile(
//                   leading: Image.network(product['imageUrl'], width: 50, height: 50, fit: BoxFit.cover),
//                   title: Text(product['name']),
//                   subtitle: Text("\$${product['price']}"),
//                   trailing: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       IconButton(
//                         icon:  Icon(Icons.edit, color: Colors.blue),
//                         onPressed: () {
//                         // Inside ProductManagementScreen ListTile
//            IconButton(
//              icon: const Icon(Icons.edit, color: Colors.red),
//             onPressed: () {
//               print("edit button is clicked");
//               Navigator.push(
//                 context,
//                    MaterialPageRoute(
//                       builder: (context) => UpdateProductScreen(product: product),
//       ),
//     );
//   },
// );
//                         },
//                       ),
//                       IconButton(
//                         icon: const Icon(Icons.delete, color: Colors.red),
//                         onPressed: () => _deleteProduct(product.id),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_shopping_app/screens/Admin/updateProduct.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProductManagementScreen extends StatelessWidget {
  const ProductManagementScreen({Key? key}) : super(key: key);

  Future<void> _deleteProduct(String productId) async {
    await FirebaseFirestore.instance.collection('products').doc(productId).delete();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('products').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator(color: Colors.orange));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              var product = snapshot.data!.docs[index];
              return Card(
                elevation: 3,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                margin: const EdgeInsets.symmetric(vertical: 6),
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(product['imageUrl'], width: 50, height: 50, fit: BoxFit.cover),
                  ),
                  title: Text(product['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("\$${product['price']}", style: TextStyle(color: Colors.orange[800])),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Corrected Edit Button
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.orange),
                        onPressed: () {
                         context.push('/update-product', extra: product); // Pass the entire product document
                          
                        },
                      ),
                      // Delete Button
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.brown),
                        onPressed: () => _deleteProduct(product.id),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
