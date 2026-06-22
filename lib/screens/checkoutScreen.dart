import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_shopping_app/Views/cartModel.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';



class CheckoutScreen extends StatefulWidget {
  final List<CartItem> cartItems;
  final double totalAmount;

  const CheckoutScreen({Key? key, required this.cartItems, required this.totalAmount}) : super(key: key);

  @override
  _CheckoutScreenState createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final TextEditingController _addressController = TextEditingController();
  bool _isLoading = false;
Future<void> _placeOrder(BuildContext context, String currentAddress) async {
  // 1. Validation
  if (currentAddress.trim().isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Please enter a valid delivery address")),
    );
    return;
  }

  setState(() => _isLoading = true);

  try {
    final firestore = FirebaseFirestore.instance;

    // We use a transaction to ensure stock is checked and updated atomically
    await firestore.runTransaction((transaction) async {
      
      // A. Verify stock for every item in the cart
      for (var item in widget.cartItems) {
        DocumentReference productRef = firestore.collection('products').doc(item.productId);
        DocumentSnapshot productSnapshot = await transaction.get(productRef);

        if (!productSnapshot.exists) {
          throw Exception("Product ${item.name} is no longer available.");
        }

        int currentStock = (productSnapshot['quantity'] as num?)?.toInt() ?? 0;
        
        if (currentStock < item.quantity) {
          throw Exception("Not enough stock for ${item.name}. Only $currentStock left.");
        }
      }

      // B. If all items pass stock check, proceed to decrement stock
      for (var item in widget.cartItems) {
        DocumentReference productRef = firestore.collection('products').doc(item.productId);
        transaction.update(productRef, {
          'quantity': FieldValue.increment(-item.quantity),
        });
      }

      // C. Save the order to the 'orders' collection
      DocumentReference orderRef = firestore.collection('orders').doc();
      transaction.set(orderRef, {
        'userId': FirebaseAuth.instance.currentUser?.uid,
        'address': currentAddress,
        'items': widget.cartItems.map((item) => item.toMap()).toList(),
        'totalAmount': widget.totalAmount,
        'status': 'Pending',
        'createdAt': FieldValue.serverTimestamp(),
      });
    });

    // Success: Navigate away
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Order placed successfully!"), backgroundColor: Colors.green),
    );
    context.go('/home');

  } catch (e) {
    // Handle errors (e.g., Insufficient stock exception)
    if (!mounted) return;
    String errorMessage = e.toString().contains("Exception:") 
        ? e.toString().replaceAll("Exception: ", "") 
        : "Failed to place order. Please try again.";
        
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(errorMessage), backgroundColor: Colors.red),
    );
  } finally {
    if (mounted) setState(() => _isLoading = false);
  }
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Checkout", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Address Section
            Container(
              decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(15)),
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: TextField(
                controller: _addressController,
                decoration: const InputDecoration(border: InputBorder.none, labelText: "Delivery Address", prefixIcon: Icon(Icons.location_on)),
              ),
            ),
            const SizedBox(height: 20),
            // Summary Card
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15), side: BorderSide(color: Colors.grey[200]!)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Total Amount", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    Text("\$${widget.totalAmount.toStringAsFixed(2)}", style: const TextStyle(fontSize: 18, color: Colors.orange, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            const Spacer(),
            // Checkout Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                onPressed: _isLoading ? null : () => _placeOrder(context, _addressController.text),
                child: _isLoading 
                  ? const CircularProgressIndicator(color: Colors.white) 
                  : const Text("Place Order", style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}