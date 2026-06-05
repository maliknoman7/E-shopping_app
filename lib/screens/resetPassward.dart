// views/forget_password_screen.dart
import 'package:ecommerce_shopping_app/Views/forgetPassward.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../routes/app-routes.dart';

class ForgetPasswordScreen extends ConsumerStatefulWidget {
  const ForgetPasswordScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends ConsumerState<ForgetPasswordScreen> {
  final TextEditingController _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double bottomPadding = MediaQuery.of(context).padding.bottom;

    // React to code status updates outside layout lifecycle
    ref.listen<ForgetPasswordUiState>(forgetPasswordViewModelProvider, (previous, next) {
      if (next.errorMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.errorMessage!), backgroundColor: Colors.redAccent),
        );
      }
      if (next.codeSent) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("OTP Code sent via SMS successfully!"), backgroundColor: Colors.green),
        );
        // Pass verificationId forward onto Screen 4 via extra route arguments
        context.push(AppRoutes.forgetPassword, extra: next.verificationId);
      }
    });

    final uiState = ref.watch(forgetPasswordViewModelProvider);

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
                  // Top Header / Back Utility Component Row
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    child: Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300, width: 1.5),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.black87),
                            onPressed: () => context.pop(),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Brand Core Imagery Logo Assets Block
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: screenHeight * 0.03),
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

                  // Dark Interactive Bottom Card Matrix Design
                  Container(
                    width: screenWidth,
                    constraints: BoxConstraints(
                      minHeight: screenHeight * 0.62,
                    ),
                    decoration: const BoxDecoration(
                      color: Color(0xFF0C0C0C),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(40),
                      ),
                    ),
                    padding: EdgeInsets.fromLTRB(
                      24.0,
                      40.0,
                      24.0,
                      bottomPadding > 0 ? bottomPadding + 16 : 24.0,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Text(
                          'Reset your Password',
                          style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 12),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Text(
                            'We need your Phone number so we can send you the password reset code.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey[600], fontSize: 14, height: 1.4),
                          ),
                        ),
                        const SizedBox(height: 40),

                        // Form input setup (Matching your screenshot prefix look)
                        TextField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          style: const TextStyle(color: Colors.white, fontSize: 15),
                          decoration: InputDecoration(
                            hintText: 'Mobile Number',
                            hintStyle: const TextStyle(color: Colors.grey, fontSize: 15),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 14.0),
                              child: Icon(Icons.remove_red_eye_outlined, color: Colors.grey[700], size: 22),
                            ),
                            filled: true,
                            fillColor: const Color(0xFF161616),
                            contentPadding: const EdgeInsets.symmetric(vertical: 20),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(color: Colors.grey[900]!),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(color: Colors.grey[900]!),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: const BorderSide(color: Color(0xFFFF7A00), width: 1),
                            ),
                          ),
                        ),
                        const SizedBox(height: 40),

                        // Main Orange Trigger Action Button
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: uiState.isLoading
                                ? null
                                : () {
                                    ref.read(forgetPasswordViewModelProvider.notifier).sendResetOtp(
                                          _phoneController.text,
                                        );
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFF7A00),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              elevation: 0,
                            ),
                            child: const Text(
                              'Sign Up', // Keeping button string matching design photo spec
                              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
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
                child: const Center(
                  child: CircularProgressIndicator(color: Color(0xFFFF7A00)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}