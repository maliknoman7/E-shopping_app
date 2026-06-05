import 'package:flutter/material.dart';

class SplashScreen3 extends StatefulWidget {
  const SplashScreen3({Key? key}) : super(key: key);

  @override
  State<SplashScreen3> createState() => _SplashScreen3State();
}

class _SplashScreen3State extends State<SplashScreen3> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Add your local asset image paths right here
  final List<Map<String, String>> _onboardingData = [
    {
      'image': 'assets/image2.png', // <-- YOUR FIRST LOCAL ASSET
      'title': 'Free-Spirited Fashion Finds',
      'description': 'Browse thousands of products, from fashion to tech. Find what you love, effortlessly.',
    },
    {
      'image': 'assets/image3.png', // <-- YOUR SECOND LOCAL ASSET
      'title': 'Dressing Well Made Easy',
      'description': 'Discover a Collection That Speaks Volumes in Silence',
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
                        
                        // Local Image Display
                        Image.asset(
                          _onboardingData[index]['image']!,
                          height: screenHeight * 0.42, // Takes exactly 42% of screen height
                          width: screenWidth * 0.90,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            // Fallback container if the asset paths are misspelled or missing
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

            // Carousel Page Indicators (Dots)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3, // Keeps exactly 3 indicator dots matching your design mockups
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
                bottomPadding > 0 ? bottomPadding + 16 : 32.0, // Safely handles device chin paddings
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min, // Card only consumes necessary space
                children: [
                  // Title Text
                  Text(
                    _onboardingData[_currentPage >= _onboardingData.length ? 0 : _currentPage]['title']!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: screenWidth * 0.065, // Dynamically scales layout font based on device width
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  // Description Text
                  Text(
                    _onboardingData[_currentPage >= _onboardingData.length ? 0 : _currentPage]['description']!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.grey[400],
                      fontSize: screenWidth * 0.038,
                      height: 1.4,
                    ),
                  ),
                  
                  const SizedBox(height: 32),

                  // Call to Action Buttons
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_currentPage < _onboardingData.length - 1) {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        } else {
                          // TODO: Put your dashboard/auth landing page routing logic here
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF7A00),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Next',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  GestureDetector(
                    onTap: () {
                      // TODO: Put your direct routing to Auth/Login screen here
                    },
                    child: RichText(
                      text: const TextSpan(
                        text: 'Already have an account? ',
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                        children: [
                          TextSpan(
                            text: 'Log In',
                            style: TextStyle(
                              color: Color(0xFFFF7A00),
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