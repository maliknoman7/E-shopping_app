import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid;
     // Ensure this is at the top of your OrderDetailScreen
    // print("Current User ID in OrderHistoryScreen: $uid"); // Debugging line
    return Scaffold(
      backgroundColor: const Color(0xFFFCFCFC), // Matches your Home Screen
     appBar: AppBar(
  title: const Text("My Orders", style: TextStyle(color: Colors.white)),
  backgroundColor: Colors.orange,
  leading: IconButton(
    icon: const Icon(Icons.arrow_back, color: Colors.white),
    onPressed: () {
      // Custom pop logic:
      if (context.canPop()) {
        context.pop();
      } else {
        context.go('/profile'); // Fallback to profile if no back stack
      }
    },
  ),
),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('orders')
            .where('userId', isEqualTo: uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Colors.orange));
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No orders found."));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: snapshot.data!.docs.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              var order = snapshot.data!.docs[index];
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
                ),
                child: ListTile(
                  title: Text("Order #${order.id.substring(0, 8).toUpperCase()}", style: const TextStyle(fontWeight: FontWeight.bold)),
                  // subtitle: Text("Status: ${order['status']}"),
                  trailing: const Icon(Icons.arrow_forward_ios, color: Colors.orange, size: 16),
                  onTap: () => context.push('/order-details', extra: order.id),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
