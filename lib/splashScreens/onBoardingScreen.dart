import 'package:ecommerce_shopping_app/routes/app-routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ResponsiveOnboardingScreen extends StatelessWidget {
  const ResponsiveOnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color brandOrange = Color(0xFFFF7A00);
    const Color darkCardBg = Color(0xFF1E1C1C);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false, // Allows dark bottom sheet to bleed into the system navigation area
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                // Forces the content to be at least the height of the screen
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    verticalDirection: VerticalDirection.down,
                    children: [
                      
                      // 1. Dynamic Illustration Area
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Center(
                            child: Image.network(
                             'assets/image2.png',
                              fit: BoxFit.contain,
                              // Adapts smoothly to changing heights
                              height: constraints.maxHeight * 0.35, 
                              errorBuilder: (context, error, stackTrace) => const Icon(
                                Icons.shopping_bag_outlined,
                                size: 120,
                                color: brandOrange,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // 2. Page Indicator Dots
                      Padding(
                        padding: const EdgeInsets.only(bottom: 24.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              width: 24,
                              height: 8,
                              decoration: BoxDecoration(
                                color: brandOrange,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: brandOrange.withOpacity(0.4),
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: brandOrange.withOpacity(0.4),
                                shape: BoxShape.circle,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // 3. Responsive Bottom Card
                      Container(
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          color: darkCardBg,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(40.0),
                          ),
                        ),
                        padding: EdgeInsets.only(
                          left: 32.0,
                          right: 32.0,
                          top: 40.0,
                          // Accounts for devices with/without bottom physical buttons
                          bottom: MediaQuery.of(context).padding.bottom > 0 
                              ? MediaQuery.of(context).padding.bottom + 20 
                              : 40.0,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const Text(
                              'Free-Spirited Fashion Finds',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                letterSpacing: -0.5,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Browse thousands of products, from fashion to tech. Find what you love, effortlessly.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.grey[400],
                                fontSize: 14,
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 40),
                            
                            // Action CTA Button
                            SizedBox(
                              width: double.infinity,
                              height: 56,
                              child: ElevatedButton(
                                onPressed: () {

                                timer: const Duration(seconds: 4); () {
  context.go(AppRoutes.splash3); // Clears splash from history stack
                                };

                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: brandOrange,
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16.0),
                                  ),
                                ),
                                child: const Text(
                                  'Next',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 24),

                            // Footer Log In Text
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Already have an account? ',
                                  style: TextStyle(color: Colors.grey[400], fontSize: 14),
                                ),
                                GestureDetector(
                                  onTap: () {},
                                  child: const Text(
                                    'Log In',
                                    style: TextStyle(
                                      color: brandOrange,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}