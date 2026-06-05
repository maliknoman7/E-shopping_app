import 'package:ecommerce_shopping_app/Views/resetpasswardView.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../routes/app-routes.dart';

class ResetPasswordScreen extends ConsumerStatefulWidget {
  const ResetPasswordScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double bottomPadding = MediaQuery.of(context).padding.bottom;

    // Listen for completion states or input errors
    ref.listen<ResetPasswordUiState>(resetPasswordViewModelProvider, (previous, next) {
      if (next.errorMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.errorMessage!), backgroundColor: Colors.redAccent),
        );
      }
      if (next.isSuccess) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Password updated successfully!"), backgroundColor: Colors.green),
        );
        context.go(AppRoutes.login); // Take them back to login page layout on success
      }
    });

    final uiState = ref.watch(resetPasswordViewModelProvider);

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
                  // Top Header Arrow Back Button Action Row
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
                            onPressed: () => context.go(AppRoutes.login), // Targets your login stream route setup
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Brand Core Logo Identity Block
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

                  // Dark Dynamic Rounded Container Sheet Matching Image Spec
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
                            'Enter your new strong password below to secure your application identity credentials.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey[600], fontSize: 14, height: 1.4),
                          ),
                        ),
                        const SizedBox(height: 32),

                        // Input field 1: New Password
                        _buildPasswordField(
                          controller: _passwordController,
                          hint: 'New Password',
                          obscureText: uiState.obscureNewPassword,
                          onToggle: () => ref
                              .read(resetPasswordViewModelProvider.notifier)
                              .toggleNewPasswordVisibility(),
                        ),
                        const SizedBox(height: 16),

                        // Input field 2: Confirm Password
                        _buildPasswordField(
                          controller: _confirmPasswordController,
                          hint: 'Confirm Password',
                          obscureText: uiState.obscureConfirmPassword,
                          onToggle: () => ref
                              .read(resetPasswordViewModelProvider.notifier)
                              .toggleConfirmPasswordVisibility(),
                        ),
                        const SizedBox(height: 40),

                        // Action Validation Submission Button Layout
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: uiState.isLoading
                                ? null
                                : () {
                                    ref.read(resetPasswordViewModelProvider.notifier).updatePassword(
                                          newPassword: _passwordController.text,
                                          confirmPassword: _confirmPasswordController.text,
                                        );
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFF7A00),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              elevation: 0,
                            ),
                            child: const Text(
                              'Update Password',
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

  // Local helper building textfields matching your exact dark inputs specification 
  Widget _buildPasswordField({
    required TextEditingController controller,
    required String hint,
    required bool obscureText,
    required VoidCallback onToggle,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      style: const TextStyle(color: Colors.white, fontSize: 15),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 15),
        prefixIcon: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0),
          child: Icon(Icons.remove_red_eye_outlined, color: Colors.grey[700], size: 22),
        ),
        suffixIcon: GestureDetector(
          onTap: onToggle,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0),
            child: Icon(
              obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
              color: Colors.grey[600],
              size: 20,
            ),
          ),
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
    );
  }
}