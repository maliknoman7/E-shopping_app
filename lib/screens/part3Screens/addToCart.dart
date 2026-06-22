import 'package:ecommerce_shopping_app/Views/cartModel.dart';
import 'package:ecommerce_shopping_app/screens/checkoutScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartProvider);
    final cartNotifier = ref.read(cartProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Cart", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Column(
        children: [
          // 1. The List Section
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: cartItems.length,
              separatorBuilder: (_, __) => const SizedBox(height: 20),
              itemBuilder: (context, index) {
                final item = cartItems[index];
                return Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.network(item.imageUrl, width: 90, height: 90, fit: BoxFit.fitHeight),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          Text("\$${item.price.toStringAsFixed(2)}", style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                          Text("quantity Item: ${item.quantity}", style: const TextStyle(color: Colors.grey,fontWeight: FontWeight.w500, fontSize: 16 )),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              CircleAvatar(radius: 10, backgroundColor: item.selectedColor),
                              const SizedBox(width: 10),
                              Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2), decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(5)), child: Text(item.selectedSize)),
                            ],
                          )
                        ],
                      ),
                    ),
                    IconButton(onPressed: () => cartNotifier.removeItem(item.productId), icon: const Icon(Icons.delete, color: Colors.redAccent)),
                  ],
                );
              },
            ),
          ),
          
          // 2. The Total/Footer Section
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                _buildTotalRow("Total", cartNotifier.subtotal),
                _buildTotalRow("Shipping", cartNotifier.shipping),
                const Divider(),
                _buildTotalRow("Grand Total", cartNotifier.grandTotal, isBold: true),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                    // onPressed: ()=>context.push(extra: {'items': cartItems, 'total': cartNotifier.grandTotal}, '/checkout'),
                    onPressed:(){
                      final cartItems = ref.read(cartProvider);
                      if (cartItems.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Your cart is empty!")));
                        return;
                      }
                      context.push('/checkout', extra: {
                        'items': cartItems,
                        'total': cartNotifier.grandTotal
                      }); 
                    },
                    child: const Text("Checkout", style: TextStyle(fontSize: 18)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTotalRow(String label, double amount, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 16, fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
          Text("\$${amount.toStringAsFixed(2)}", style: TextStyle(fontSize: 16, fontWeight: isBold ? FontWeight.bold : FontWeight.w600)),
        ],
      ),
    );
  }
}