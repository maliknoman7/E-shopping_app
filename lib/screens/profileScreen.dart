
// import 'package:ecommerce_shopping_app/routes/app-routes.dart';
// import 'package:ecommerce_shopping_app/screens/EditProfile.dart';
// import 'package:ecommerce_shopping_app/screens/orderDetailScreen.dart';
// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:go_router/go_router.dart';



// class DynamicProfileScreen extends StatelessWidget {
//   const DynamicProfileScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final String uid = FirebaseAuth.instance.currentUser?.uid ?? "";

//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: StreamBuilder<DocumentSnapshot>(
//         stream: FirebaseFirestore.instance.collection('users').doc(uid).snapshots(),
//         builder: (context, snapshot) {
//           if (!snapshot.hasData) return const Center(child: CircularProgressIndicator(color: Colors.orange));
          
//           final userData = snapshot.data!.data() as Map<String, dynamic>;

//           return Column(
//             children: [
//               // Header Section with Edit Button
//               Stack(
//                 clipBehavior: Clip.none,
//                 children: [
//                   Container(
//                     height: 180,
//                     width: double.infinity,
//                     decoration: const BoxDecoration(
//                       color: Colors.orange,
//                       borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
//                     ),
//                   ),
//                   // Edit Icon
//                   Positioned(
//                     top: 50,
//                     right: 20,
//                     child: IconButton(
//                       icon: const Icon(Icons.edit, color: Colors.white),
//                       onPressed: () {
//                         // Navigate to Edit Screen and pass userData
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => EditProfileScreen(userData: userData)),
//                         );
//                       },
//                     ),
//                   ),
//                   // Avatar
//                  Positioned(
//   bottom: -30,
//   left: 0,
//   right: 0,
//   child: Center(
//     child: CircleAvatar(
//       radius: 50,
//     backgroundColor: Colors.blue,
//       child: CircleAvatar(
//         radius: 46,
//         // FIX: Change AssetsImage to AssetImage and add the path
//         backgroundImage: AssetImage('assets/jeans.jpg'), 
//       ),
//     ),
//   ),
// ),
//                 ],
//               ),
              
//               const SizedBox(height: 50),
              
//               // Dynamic Info List
//               Expanded(
//                 child: ListView(
//                   padding: const EdgeInsets.symmetric(horizontal: 20),
//                   children: [
//                     _buildInfoTile(Icons.person, "Full Name", userData['name'] ?? "User"),
//                     _buildInfoTile(Icons.shopping_bag, "My Orders", "View your order history",
//                      onTap: () => context.go(AppRoutes.orderHistory)), // Replace with actual order screen
//                     _buildInfoTile(Icons.location_on, "Shipping Address", userData['address'] ?? "Add address"),
//                     _buildInfoTile(Icons.phone, "Phone Number", userData['phone'] ?? "Add number"),
//                     _buildInfoTile(Icons.email, "E-Mail", userData['email'] ?? "No email"),
//                     const Divider(),
//                     ListTile(
//                       leading: const Icon(Icons.logout, color: Colors.red),
//                       title: const Text("Logout", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
//                       onTap: ()async {
//                         await FirebaseAuth.instance.signOut();
//                         if(context.mounted) {
//                           context.go('/login');
//                         }
//                       }
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }

//   // Updated to accept optional onTap
//   Widget _buildInfoTile(IconData icon, String title, String subtitle, {VoidCallback? onTap}) {
//     return ListTile(
//       onTap: onTap,
//       leading: Container(
//         padding: const EdgeInsets.all(8),
//         decoration: BoxDecoration(color: Colors.orange.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
//         child: Icon(icon, color: Colors.orange),
//       ),
//       title: Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
//       subtitle: Text(subtitle, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//       trailing: const Icon(Icons.chevron_right, color: Colors.grey),
//     );
//   }
// }
import 'package:ecommerce_shopping_app/routes/app-routes.dart';
import 'package:ecommerce_shopping_app/screens/EditProfile.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';

class DynamicProfileScreen extends StatelessWidget {
  const DynamicProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final String uid = FirebaseAuth.instance.currentUser?.uid ?? "";

    return Scaffold(
      backgroundColor: Colors.white,
      body: uid.isEmpty
          ? const Center(child: Text("No user logged in"))
          : StreamBuilder<DocumentSnapshot>(
              stream: FirebaseFirestore.instance.collection('users').doc(uid).snapshots(),
              builder: (context, snapshot) {
                // 1. Handle Loading
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator(color: Colors.orange));
                }

                // 2. Handle missing data or non-existent document
                if (!snapshot.hasData || !snapshot.data!.exists) {
                  return const Center(child: Text("User profile not found."));
                }

                // 3. Safely cast the data
                final userData = snapshot.data!.data() as Map<String, dynamic>;

                return _buildProfileUI(context, userData);
              },
            ),
    );
  }

  Widget _buildProfileUI(BuildContext context, Map<String, dynamic> userData) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: 180,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
              ),
            ),
            Positioned(
              top: 50,
              right: 20,
              child: IconButton(
                icon: const Icon(Icons.edit, color: Colors.white),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => EditProfileScreen(userData: userData)),
                  );
                },
              ),
            ),
            Positioned(
              bottom: -30,
              left: 0,
              right: 0,
              child: Center(
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.blue,
                  child: CircleAvatar(
                    radius: 46,
                    backgroundImage: AssetImage('assets/jeans.jpg'),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 50),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            children: [
              _buildInfoTile(Icons.person, "Full Name", userData['name'] ?? "User"),
              _buildInfoTile(Icons.shopping_bag, "My Orders", "View your order history",
                  onTap: () => context.go(AppRoutes.orderHistory)),
              _buildInfoTile(Icons.location_on, "Shipping Address", userData['address'] ?? "Add address"),
              _buildInfoTile(Icons.phone, "Phone Number", userData['phone'] ?? "Add number"),
              _buildInfoTile(Icons.email, "E-Mail", userData['email'] ?? "No email"),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text("Logout", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                onTap: () async {
                  await FirebaseAuth.instance.signOut();
                  if (context.mounted) {
                    context.go('/login');
                  }
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoTile(IconData icon, String title, String subtitle, {VoidCallback? onTap}) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: Colors.orange.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: Colors.orange),
      ),
      title: Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
    );
  }
}