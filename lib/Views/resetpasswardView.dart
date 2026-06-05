import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart'; // Kept to match your existing environment layer

class ResetPasswordUiState {
  final bool isLoading;
  final bool isSuccess;
  final String? errorMessage;
  final bool obscureNewPassword;
  final bool obscureConfirmPassword;

  ResetPasswordUiState({
    this.isLoading = false,
    this.isSuccess = false,
    this.errorMessage,
    this.obscureNewPassword = true,
    this.obscureConfirmPassword = true,
  });

  ResetPasswordUiState copyWith({
    bool? isLoading,
    bool? isSuccess,
    String? errorMessage,
    bool? obscureNewPassword,
    bool? obscureConfirmPassword,
  }) {
    return ResetPasswordUiState(
      isLoading: isLoading ?? this.isLoading,
      isSuccess: isSuccess ?? this.isSuccess,
      errorMessage: errorMessage,
      obscureNewPassword: obscureNewPassword ?? this.obscureNewPassword,
      obscureConfirmPassword: obscureConfirmPassword ?? this.obscureConfirmPassword,
    );
  }
}

class ResetPasswordViewModel extends StateNotifier<ResetPasswordUiState> {
  ResetPasswordViewModel() : super(ResetPasswordUiState());

  void toggleNewPasswordVisibility() {
    state = state.copyWith(obscureNewPassword: !state.obscureNewPassword);
  }

  void toggleConfirmPasswordVisibility() {
    state = state.copyWith(obscureConfirmPassword: !state.obscureConfirmPassword);
  }

  Future<void> updatePassword({
    required String newPassword,
    required String confirmPassword,
  }) async {
    if (newPassword.trim().isEmpty || confirmPassword.trim().isEmpty) {
      state = state.copyWith(errorMessage: "Please fill in all fields");
      return;
    }

    if (newPassword != confirmPassword) {
      state = state.copyWith(errorMessage: "Passwords do not match");
      return;
    }

    state = state.copyWith(isLoading: true);

    try {
      // Fake delay to show processing response
      await Future.delayed(const Duration(seconds: 2));
      state = state.copyWith(isLoading: false, isSuccess: true);
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }
}

final resetPasswordViewModelProvider =
    StateNotifierProvider<ResetPasswordViewModel, ResetPasswordUiState>((ref) {
  return ResetPasswordViewModel();
});