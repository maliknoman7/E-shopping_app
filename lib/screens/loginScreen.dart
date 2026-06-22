// import 'package:ecommerce_shopping_app/Views/loginView-model.dart';
// import 'package:ecommerce_shopping_app/routes/app-routes.dart';
// import 'package:ecommerce_shopping_app/screens/signUp-screen.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';

// class LoginScreen extends ConsumerStatefulWidget {
//   const LoginScreen({Key? key}) : super(key: key);

//   @override
//   ConsumerState<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends ConsumerState<LoginScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController _mobileController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();

//   bool _obscurePassword = true;

//   @override
//   void dispose() {
//     _mobileController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   void _showAccountNotFoundDialog() {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         backgroundColor: const Color(0xFF1A1A1A),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         title: const Text("Account Not Found", style: TextStyle(color: Colors.white)),
//         content: const Text(
//           "No account exists for this mobile number. Would you like to create a new account?",
//           style: TextStyle(color: Colors.grey),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
//           ),
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: const Color(0xFFFF7A00),
//               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//             ),
//             onPressed: () {
//               Navigator.pop(context); // Close dialog
//               context.push(AppRoutes.signUp); // Preferred GoRouter navigation pattern
//             },
//             child: const Text("Create Account", style: TextStyle(color: Colors.white)),
//           ),
//         ],
//       ),
//     );
//   }

//   void _submitLogin() {
//     String phone = _mobileController.text.trim();
//     String password = _passwordController.text.trim();

//     if (phone.isEmpty || password.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Please fill in all input fields'), backgroundColor: Colors.redAccent),
//       );
//       return;
//     }

//     // --- Static Admin Interception ---
//     if (phone == "03001234567" && password == "admin123") {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Welcome Admin!"), backgroundColor: Colors.orange),
//       );
//       context.go(AppRoutes.adminPanel); // Sends to admin path, removing login stack
//     } else {
//       // --- Standard Customer Sign In Execution Flow ---
//       ref.read(loginViewModelProvider.notifier).loginWithMobile(
//             mobileNumber: phone,
//             password: password,
//           );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final double screenHeight = MediaQuery.of(context).size.height;
//     final double screenWidth = MediaQuery.of(context).size.width;
//     final double bottomPadding = MediaQuery.of(context).padding.bottom;

//     ref.listen<LoginUiState>(loginViewModelProvider, (previous, next) {
//       if (next.errorMessage != null) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text(next.errorMessage!), backgroundColor: Colors.redAccent),
//         );
//       }
//       if (next.userNotFound) {
//         _showAccountNotFoundDialog();
//       }
//       if (next.isSuccess) {
      
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("Logged in successfully!"), backgroundColor: Colors.green),
//         );
//         context.go(AppRoutes.homeScreen); // Sends customers directly to Home Screen Catalog
//       }
//     });

//     final uiState = ref.watch(loginViewModelProvider);

//     return Scaffold(
//       backgroundColor: Colors.white,
//       resizeToAvoidBottomInset: true,
//       body: SafeArea(
//         bottom: false,
//         child: Stack(
//           children: [
//             SingleChildScrollView(
//               physics: const ClampingScrollPhysics(),
//               child: Column(
//                 children: [
//                   // Back Button Section
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
//                     child: Row(
//                       children: [
//                         Container(
//                           decoration: BoxDecoration(
//                             border: Border.all(color: Colors.grey.shade300, width: 1.5),
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: IconButton(
//                             icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.black87),
//                             onPressed: () => context.pop(),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   // Brand Logo & Text Header
//                   Padding(
//                     padding: EdgeInsets.symmetric(vertical: screenHeight * 0.04),
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Image.asset(
//                           'assets/images/brand_logo.png',
//                           height: screenHeight * 0.10,
//                           fit: BoxFit.contain,
//                           errorBuilder: (context, error, stackTrace) => const Icon(
//                             Icons.shopping_bag_outlined,
//                             size: 64,
//                             color: Color(0xFFFF7A00),
//                           ),
//                         ),
//                         const SizedBox(height: 12),
//                         const Text(
//                           'FRADEL & SPIES',
//                           style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 1.5),
//                         ),
//                         const Text(
//                           'Unbox Joy. Unleash Style',
//                           style: TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w500),
//                         ),
//                       ],
//                     ),
//                   ),

//                   // Form Container Sheet
//                   Container(
//                     width: screenWidth,
//                     constraints: BoxConstraints(
//                       minHeight: screenHeight * 0.60,
//                     ),
//                     decoration: const BoxDecoration(
//                       color: Color(0xFF0C0C0C),
//                       borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
//                     ),
//                     padding: EdgeInsets.fromLTRB(
//                       24.0,
//                       40.0,
//                       24.0,
//                       bottomPadding > 0 ? bottomPadding + 16 : 24.0,
//                     ),
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         const Text(
//                           'Welcome Back!',
//                           style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
//                         ),
//                         const SizedBox(height: 8),
//                         Text(
//                           'Enter your details below',
//                           style: TextStyle(color: Colors.grey[600], fontSize: 14),
//                         ),
//                         const SizedBox(height: 32),

//                         // Mobile Input
//                         _buildTextField(
//                           controller: _mobileController,
//                           hint: 'Mobile Number',
//                           icon: Icons.phone_android_rounded,
//                           keyboardType: TextInputType.phone,
//                         ),
//                         const SizedBox(height: 16),

//                         // Password Input (With tap toggle functionality built-in)
//                         _buildTextField(
//                           controller: _passwordController,
//                           hint: 'Password',
//                           icon: _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
//                           obscureText: _obscurePassword,
//                           isPassword: true,
//                           onIconTap: () => setState(() => _obscurePassword = !_obscurePassword),
//                         ),
                        
//                         // Forget Password Link Alignment
//                         Align(
//                           alignment: Alignment.centerRight,
//                           child: TextButton(
//                             onPressed: () => context.push(AppRoutes.resetPassword),
//                             child: const Text(
//                               'Forget your password ?',
//                               style: TextStyle(color: Color(0xFFFF7A00), fontSize: 13, fontWeight: FontWeight.w600),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 24),

//                         // Login Action Button
//                         SizedBox(
//                           width: double.infinity,
//                           height: 56,
//                           child: ElevatedButton(
//                             onPressed: uiState.isLoading ? null : _submitLogin,
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: const Color(0xFFFF7A00),
//                               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//                               elevation: 0,
//                             ),
//                             child: const Text(
//                               'Login',
//                               style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 40),

//                         // Footer Account Option Redirect Navigation
//                         GestureDetector(
//                           onTap: () => context.push(AppRoutes.signUp),
//                           child: RichText(
//                             text: const TextSpan(
//                               text: "Don't have an account? ",
//                               style: TextStyle(color: Colors.grey, fontSize: 14),
//                               children: [
//                                 TextSpan(
//                                   text: 'Sign Up',
//                                   style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             if (uiState.isLoading)
//               Container(
//                 color: Colors.black45,
//                 child: const Center(
//                   child: CircularProgressIndicator(color: Color(0xFFFF7A00)),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String hint,
//     required IconData icon,
//     bool obscureText = false,
//     bool isPassword = false,
//     VoidCallback? onIconTap,
//     TextInputType? keyboardType,
//   }) {
//     return Container(
//       decoration: BoxDecoration(
//         color: const Color(0xFF161616),
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: TextField(
//         controller: controller,
//         obscureText: obscureText,
//         keyboardType: keyboardType,
//         style: const TextStyle(color: Colors.white, fontSize: 15),
//         decoration: InputDecoration(
//           hintText: hint,
//           hintStyle: const TextStyle(color: Colors.grey, fontSize: 15),
//           suffixIcon: isPassword
//               ? GestureDetector(
//                   onTap: onIconTap,
//                   child: Icon(icon, color: Colors.grey[600], size: 22),
//                 )
//               : null,
//           prefixIcon: !isPassword 
//               ? Icon(icon, color: Colors.grey[600], size: 22) 
//               : const Icon(Icons.lock_outline_rounded, color: Colors.grey, size: 22),
//           border: InputBorder.none,
//           contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
//         ),
//       ),
//     );
//   }
// }
import 'package:ecommerce_shopping_app/Views/loginView-model.dart';
import 'package:ecommerce_shopping_app/routes/app-routes.dart';
import 'package:ecommerce_shopping_app/screens/signUp-screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _obscurePassword = true;

  @override
  void dispose() {
    _mobileController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showAccountNotFoundDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("Account Not Found", style: TextStyle(color: Colors.white)),
        content: const Text(
          "No account exists for this mobile number. Would you like to create a new account?",
          style: TextStyle(color: Colors.grey),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF7A00),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () {
              Navigator.pop(context);
              context.push(AppRoutes.signUp);
            },
            child: const Text("Create Account", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Future<void> _submitLogin() async {
    String phone = _mobileController.text.trim();
    String password = _passwordController.text.trim();

    if (phone.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all input fields'), backgroundColor: Colors.redAccent),
      );
      return;
    }

    if (phone == "03001234567" && password == "admin123") {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Welcome Admin!"), backgroundColor: Colors.orange),
      );
      context.go(AppRoutes.adminPanel);
    } else {
      ref.read(loginViewModelProvider.notifier).loginWithMobile(
            mobileNumber: phone,
            password: password,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double bottomPadding = MediaQuery.of(context).padding.bottom;

    ref.listen<LoginUiState>(loginViewModelProvider, (previous, next) async {
      if (next.errorMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.errorMessage!), backgroundColor: Colors.redAccent),
        );
      }
      if (next.userNotFound) {
        _showAccountNotFoundDialog();
      }
      if (next.isSuccess) {
        // Fetch role from Firestore after successful auth
        final user = FirebaseAuth.instance.currentUser;
        if (user != null) {
          final doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
          final role = doc.data()?['role'] ?? 'user';

          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Logged in successfully!"), backgroundColor: Colors.green),
            );
            
            // Navigate based on role
            if (role == 'admin') {
              context.go(AppRoutes.adminPanel);
            } else {
              context.go(AppRoutes.homeScreen);
            }
          }
        }
      }
    });

    final uiState = ref.watch(loginViewModelProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    child: Row(
                      children: [
                       
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: screenHeight * 0.04),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          'assets/images/brand_logo.png',
                          height: screenHeight * 0.10,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) => const Icon(
                            Icons.shopping_bag_outlined,
                            size: 64,
                            color: Color(0xFFFF7A00),
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'FRADEL & SPIES',
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 1.5),
                        ),
                        const Text(
                          'Unbox Joy. Unleash Style',
                          style: TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: screenWidth,
                    constraints: BoxConstraints(minHeight: screenHeight * 0.60),
                    decoration: const BoxDecoration(
                      color: Color(0xFF0C0C0C),
                      borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
                    ),
                    padding: EdgeInsets.fromLTRB(
                      24.0, 40.0, 24.0,
                      bottomPadding > 0 ? bottomPadding + 16 : 24.0,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Text('Welcome Back!', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text('Enter your details below', style: TextStyle(color: Colors.grey[600], fontSize: 14)),
                        const SizedBox(height: 32),
                        _buildTextField(
                          controller: _mobileController,
                          hint: 'Mobile Number',
                          icon: Icons.phone_android_rounded,
                          keyboardType: TextInputType.phone,
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          controller: _passwordController,
                          hint: 'Password',
                          icon: _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                          obscureText: _obscurePassword,
                          isPassword: true,
                          onIconTap: () => setState(() => _obscurePassword = !_obscurePassword),
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () => context.push(AppRoutes.resetPassword),
                            child: const Text('Forget your password ?', style: TextStyle(color: Color(0xFFFF7A00), fontSize: 13, fontWeight: FontWeight.w600)),
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: uiState.isLoading ? null : _submitLogin,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFF7A00),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              elevation: 0,
                            ),
                            child: const Text('Login', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                          ),
                        ),
                        const SizedBox(height: 40),
                        GestureDetector(
                          onTap: () => context.push(AppRoutes.signUp),
                          child: RichText(
                            text: const TextSpan(
                              text: "Don't have an account? ",
                              style: TextStyle(color: Colors.grey, fontSize: 14),
                              children: [
                                TextSpan(text: 'Sign Up', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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
            if (uiState.isLoading)
              Container(
                color: Colors.black45,
                child: const Center(child: CircularProgressIndicator(color: Color(0xFFFF7A00))),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscureText = false,
    bool isPassword = false,
    VoidCallback? onIconTap,
    TextInputType? keyboardType,
  }) {
    return Container(
      decoration: BoxDecoration(color: const Color(0xFF161616), borderRadius: BorderRadius.circular(16)),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: const TextStyle(color: Colors.white, fontSize: 15),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.grey, fontSize: 15),
          suffixIcon: isPassword
              ? GestureDetector(onTap: onIconTap, child: Icon(icon, color: Colors.grey[600], size: 22))
              : null,
          prefixIcon: !isPassword
              ? Icon(icon, color: Colors.grey[600], size: 22)
              : const Icon(Icons.lock_outline_rounded, color: Colors.grey, size: 22),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        ),
      ),
    );
  }
}