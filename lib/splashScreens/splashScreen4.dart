import 'package:ecommerce_shopping_app/routes/app-routes.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Screen4 extends StatefulWidget {
  const Screen4({Key? key}) : super(key: key);

  @override
  State<Screen4> createState() => _Screen4State();
}

class _Screen4State extends State<Screen4> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Fully updated dataset mapping to your 3 design screens
  final List<Map<String, String>> _onboardingData = [
    {
      'image': 'assets/image2.png', // <-- SCREEN 1 IMAGE
      'title': 'Free-Spirited Fashion Finds',
      'description': 'Browse thousands of products, from fashion to tech. Find what you love, effortlessly.',
    },
    {
      'image': 'assets/image3.png', // <-- SCREEN 2 IMAGE
      'title': 'Dressing Well Made Easy',
      'description': 'Discover a Collection That Speaks Volumes in Silence',
    },
    {
      'image': 'assets/Welcome.png', // <-- SCREEN 3 IMAGE
      'title': 'Elegance Redefined',
      'description': 'Discover a world of timeless fashion for the modern woman.',
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double bottomPadding = MediaQuery.of(context).padding.bottom;

    // Checks if the user has reached the third (last) screen
    bool isLastPage = _currentPage == _onboardingData.length - 1;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false, // Ensures the dark card snaps perfectly to the bottom edge
        child: Column(
          children: [
            // =========================================================
            // TOP SECTION: Maximized Image Space
            // =========================================================
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: _onboardingData.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Spacer(flex: 3),
                        
                        // Local Asset Image Container
                        Image.asset(
                          _onboardingData[index]['image']!,
                          height: screenHeight * 0.42, // Restricted to 42% height responsively
                          width: screenWidth * 0.90,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            // Fallback container placeholder if your assets aren't added yet
                            return Container(
                              height: screenHeight * 0.42,
                              width: screenWidth * 0.90,
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Icon(Icons.image, size: 80, color: Colors.grey),
                            );
                          },
                        ),
                        
                        const Spacer(flex: 2),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Carousel Page Indicators (3 Dots from your design)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _onboardingData.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: index == _currentPage ? 24 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: index == _currentPage 
                        ? const Color(0xFFFF7A00) 
                        : const Color(0xFFFF7A00).withOpacity(0.3),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // =========================================================
            // BOTTOM SECTION: Content-Fitting Responsive Dark Card
            // =========================================================
            Container(
              width: screenWidth,
              decoration: const BoxDecoration(
                color: Color(0xFF1E1D1D),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              padding: EdgeInsets.fromLTRB(
                32.0,
                36.0,
                32.0,
                bottomPadding > 0 ? bottomPadding + 16 : 32.0,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min, // Card only takes exactly the space it needs
                children: [
                  // Title Text
                  Text(
                    _onboardingData[_currentPage]['title']!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: screenWidth * 0.065, // Scales with screen width
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  // Description Text
                  Text(
                    _onboardingData[_currentPage]['description']!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.grey[400],
                      fontSize: screenWidth * 0.038,
                      height: 1.4,
                    ),
                  ),
                  
                  const SizedBox(height: 32),

                  // Orange Action Buttons
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        if (!isLastPage) {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        } else {
                          // Final action code goes here for the 'Get Started' screen
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF7A00),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        isLastPage ? 'Get Started' : 'Next', // Automatically updates text on last screen
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  // Login Bottom Text Link
                  GestureDetector(
                    onTap: () {
                      // Login navigation action
                      // Example navigation, replace with your actual route
                    },
                    child:RichText(
  // ⚠️ CRITICAL: Removed 'const' from here because the gesture recognizer is dynamic
  text: TextSpan(
    text: 'Already have an account? ',
    style: const TextStyle(color: Colors.grey, fontSize: 14),
    children: [
      TextSpan(
        text: 'Log In',
        // This handles the user tap action natively inside the paragraph string
        recognizer: TapGestureRecognizer()
          ..onTap = () {
            context.go(AppRoutes.login); // 🚀 Triggers GoRouter instantly
          },
        style: const TextStyle(
          color: Color(0xFFFF7A00), // Matching your premium orange accent
          fontWeight: FontWeight.bold,
        ),
      ),
    ],
  ),
),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}