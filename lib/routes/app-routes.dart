import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_shopping_app/Views/cartModel.dart';
import 'package:ecommerce_shopping_app/screens/Admin/admin-panelScreen.dart';
import 'package:ecommerce_shopping_app/screens/Admin/updateProduct.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ecommerce_shopping_app/screens/checkoutScreen.dart';
import 'package:ecommerce_shopping_app/screens/forgetPassward-screen.dart';
import 'package:ecommerce_shopping_app/screens/loginScreen.dart';
import 'package:ecommerce_shopping_app/screens/orderHistory.dart';
import 'package:ecommerce_shopping_app/screens/part3Screens/HomeScreens.dart';
import 'package:ecommerce_shopping_app/screens/part3Screens/addToCart.dart';
import 'package:ecommerce_shopping_app/screens/profileScreen.dart';
import 'package:ecommerce_shopping_app/screens/resetPassward.dart';
import 'package:ecommerce_shopping_app/screens/resetPasswardscreen.dart';
import 'package:ecommerce_shopping_app/screens/signUp-screen.dart';
import 'package:ecommerce_shopping_app/splashScreens/onBoardingScreen.dart';
import 'package:ecommerce_shopping_app/splashScreens/splash1.dart';
import 'package:ecommerce_shopping_app/splashScreens/splashScreen4.dart';
import 'package:ecommerce_shopping_app/screens/orderDetailScreen.dart'; // Ensure this is imported!

class AppRoutes {
  static const String login = '/login';
  static const String signUp = '/signup';
  static const String forgetPassword = '/forget-password';
  static const String splashScreen = '/splash';
  static const String onboarding = '/onboarding';
  static const String splash3 = '/splash3';
  static const String resetPassword = '/reset-password';
  static const String resetPasswardScreen = '/reset-passward-screen';
  static const String homeScreen = '/home';
  static const String adminPanel = '/adminpanel';
  static const String orderHistory = '/order-history';
  static const String orderDetails = '/order-details'; // Added this
  static const String checkout = '/checkout';
  static const String updateProduct = '/update-product';
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash3,
    routes: [
      // 1. Auth & Utility Routes
      GoRoute(path: AppRoutes.login, builder: (context, state) => const LoginScreen()),
      GoRoute(path: AppRoutes.onboarding, builder: (context, state) => const ResponsiveOnboardingScreen()),
      GoRoute(path: AppRoutes.splash3, builder: (context, state) => const Screen4()),
      GoRoute(path: AppRoutes.signUp, builder: (context, state) => const SignUpScreen()),
      GoRoute(path: AppRoutes.forgetPassword, builder: (context, state) => const CreateNewPasswordScreen()),
      GoRoute(path: AppRoutes.splashScreen, builder: (context, state) => const WelcomeScreen()),
      GoRoute(path: AppRoutes.resetPasswardScreen, builder: (context, state) => const ResetPasswordScreen()),
      GoRoute(path: AppRoutes.resetPassword, builder: (context, state) => const ForgetPasswordScreen()),
      GoRoute(path: AppRoutes.adminPanel, builder: (context, state) => const AdminPanelScreen()),
      GoRoute(path: AppRoutes.orderHistory, builder: (context, state) =>  OrderHistoryScreen()),
       GoRoute(
  path: AppRoutes.updateProduct, 
  builder: (context, state) {
    // 1. Retrieve the product passed via 'extra'
    // 2. Cast it to QueryDocumentSnapshot to match your screen's requirement
    final product = state.extra as QueryDocumentSnapshot;
    
    return UpdateProductScreen(product: product);
  },
),
      
      
      // Order Detail Route (Passed string ID)
      GoRoute(
        path: AppRoutes.orderDetails,
        builder: (context, state) => OrderDetailScreen(orderId: state.extra as String),
      ),

      // Checkout Route (Passed Map of items)
      GoRoute(
        path: AppRoutes.checkout,
        builder: (context, state) {
          final args = state.extra as Map<String, dynamic>;
          return CheckoutScreen(
            cartItems: args['items'] as List<CartItem>, // Ensure this matches the type you expect
            totalAmount: args['total'] as double,
          );
        },
      ),

      // 2. Main App Shell
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => ScaffoldWithBottomNavBar(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(routes: [GoRoute(path: AppRoutes.homeScreen, builder: (context, state) => const HomeScreen())]),

          StatefulShellBranch(routes: [GoRoute(path: '/cart', builder: (context, state) => const CartScreen())]),
          
          StatefulShellBranch(routes: [GoRoute(path: '/settings', builder: (context, state) => const Scaffold(body: Center(child: Text("Settings"))))]),
                    StatefulShellBranch(routes: [GoRoute(path: '/profile', builder: (context, state) => const DynamicProfileScreen())]),
        ],
      ),
    ],
  );
});

// Bottom Nav Widget
class ScaffoldWithBottomNavBar extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const ScaffoldWithBottomNavBar({required this.navigationShell, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.orange,
        currentIndex: navigationShell.currentIndex,
        onTap: (index) => navigationShell.goBranch(index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Home"),
         
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: "Cart"),

          BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), label: "Settings"),
           BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}