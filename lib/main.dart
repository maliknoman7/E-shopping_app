// main.dart
import 'package:ecommerce_shopping_app/firebase_options.dart';
import 'package:ecommerce_shopping_app/routes/app-routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart'; // 👈 1. Added this critical import

void main() async { // 👈 2. Added 'async' here so we can use await
  // Always include this line when working with asynchronous initializations (like Firebase)
  WidgetsFlutterBinding.ensureInitialized();
  
  // 👈 3. Initialize Firebase before the widget tree boots up
  await Firebase.initializeApp(
    // Optional: You can specify Firebase options here if you have a custom setup
    options: DefaultFirebaseOptions.currentPlatform,
  ); 
  
  runApp(
    // The ProviderScope houses your Riverpod state system globally
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // We watch the routerProvider config we created in Step 2
    final goRouter = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Fradel & Spies',
      debugShowCheckedModeBanner: false,
      
      // 🚀 CRITICAL: This hooks your app up to GoRouter's path management system
      routerConfig: goRouter,
      
      theme: ThemeData(
        primaryColor: const Color(0xFFFF7A00),
        scaffoldBackgroundColor: Colors.white,
      ),
    );
  }
}