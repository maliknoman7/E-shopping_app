import 'dart:async';

import 'package:ecommerce_shopping_app/routes/app-routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Brand design tokens
    const Color brandOrange = Color(0xFFFF7A00);
    const Color textDark = Color(0xFF1A1A1A);
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Top structural spacer to balance layout
              const SizedBox(height: 20),

              // Central Branding Content
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Logo Placeholder (Replace with Image.asset when ready)
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(  
              'assets/image1.png', 
      // This sets the logo height to exactly 18% of any screen height
      height: screenHeight * 0.5, 
      // Remove hardcoded width so the image scales proportionally based on height
      fit: BoxFit.contain, 
    ),
                      // Transform.rotate(
                      //   angle: -0.1,
                      //   child: Container(
                      //     width: 100,
                      //     height: 100,
                      //     decoration: BoxDecoration(
                      //       color: brandOrange,
                      //       borderRadius: BorderRadius.circular(16),
                      //     ),
                      //   ),
                      // ),
                      // const Icon(
                      //   Icons.shopping_cart_outlined,
                      //   size: 60,
                      //   color: textDark,
                      // ),
                     
                    ],
                  ),
                  const SizedBox(height: 24),
                  
                  // Brand Name
                  // const Text(
                  //   'FRADEL & SPIES',
                  //   style: TextStyle(
                  //     fontSize: 32,
                  //     fontWeight: FontWeight.w900,
                  //     letterSpacing: 1.5,
                  //     color: textDark,
                  //     fontFamily:'serif', 
                  //   ),
                  // ),
                  const SizedBox(height: 8),
                  
                  // Tagline
                  // const Text(
                  //   'Unbox Joy, Unleash Style',
                  //   style: TextStyle(
                  //     fontSize: 16,
                  //     fontStyle: FontStyle.italic,
                  //     color: Colors.grey,
                  //     fontFamily: 'serif', 
                  //   ),
                  // ),
                ],
              ),

              // Bottom Action Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                   
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: brandOrange,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Let’s Get Started',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}