// viewmodels/signup_viewmodel.dart
import 'package:ecommerce_shopping_app/Views/auth-state.dart';
import 'package:ecommerce_shopping_app/provider/searchProvider.dart';
import 'package:ecommerce_shopping_app/repositories/auth-repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
// Make sure this file exists with your loading/success booleans

final signUpViewModelProvider = StateNotifierProvider<SignUpViewModel, AuthUiState>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return SignUpViewModel(authRepository: authRepository);
});

class SignUpViewModel extends StateNotifier<AuthUiState> {
  final AuthRepository _authRepository;

  SignUpViewModel({required AuthRepository authRepository})
      : _authRepository = authRepository,
        super(AuthUiState());

  Future<void> registerNewUser({
    required String mobileNumber,
    required String password,
    required String confirmPassword,
    required String role,
  }) async {
    // Basic Input Validation Rules
    if (mobileNumber.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      state = AuthUiState(errorMessage: "Please fill out all fields.");
      return;
    }
    if (password.length < 6) {
      state = AuthUiState(errorMessage: "Password must be at least 6 characters long.");
      return;
    }
    if (password != confirmPassword) {
      state = AuthUiState(errorMessage: "Passwords do not match.");
      return;
    }

    // Trigger the loading state
    state = AuthUiState(isLoading: true);

    try {
      await _authRepository.signUpWithMobile(
        mobileNumber: mobileNumber,
        password: password,
        role: role,
      );
      // Success!
      state = AuthUiState(isSuccess: true);
    } catch (e) {
      // Catch duplicate numbers or firebase rules failures gracefully
      state = AuthUiState(errorMessage: e.toString().replaceAll('Exception:', ''));
    }
  }
}