import 'package:flutter/material.dart';

class AdminDrawer extends StatelessWidget {
  final Function(int) onItemSelected;

  const AdminDrawer({Key? key, required this.onItemSelected}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.orange),
            child: Text("Admin Menu", style: TextStyle(color: Colors.white, fontSize: 24)),
          ),
          ListTile(
            leading: const Icon(Icons.add_box),
            title: const Text("Insert New Product"),
            onTap: () {
              onItemSelected(0);
              Navigator.pop(context); // CLOSES the drawer
            },
          ),
          ListTile(
            leading: const Icon(Icons.list_alt),
            title: const Text("Order Management"),
            onTap: () {
              onItemSelected(1); // Triggers index 1
              Navigator.pop(context); // CLOSES the drawer
            },
          ),
          ListTile(
            leading: const Icon(Icons.inventory),
            title: const Text("Product Management"),
            onTap: () {
              onItemSelected(2); // Triggers index 2
              Navigator.pop(context); // CLOSES the drawer
            },
          ),
        ],
      ),
    );
  }
}