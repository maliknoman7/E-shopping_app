// Views/forgetPasswordViewModel.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/legacy.dart';

class ForgetPasswordUiState {
  final bool isLoading;
  final String? verificationId;
  final String? errorMessage;
  final bool codeSent;

  ForgetPasswordUiState({
    this.isLoading = false,
    this.verificationId,
    this.errorMessage,
    this.codeSent = false,
  });

  ForgetPasswordUiState copyWith({
    bool? isLoading,
    String? verificationId,
    String? errorMessage,
    bool? codeSent,
  }) {
    return ForgetPasswordUiState(
      isLoading: isLoading ?? this.isLoading,
      verificationId: verificationId ?? this.verificationId,
      errorMessage: errorMessage,
      codeSent: codeSent ?? this.codeSent,
    );
  }
}

class ForgetPasswordViewModel extends StateNotifier<ForgetPasswordUiState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  ForgetPasswordViewModel() : super(ForgetPasswordUiState());

  Future<void> sendResetOtp(String mobileNumber) async {
    if (mobileNumber.trim().isEmpty) {
      state = ForgetPasswordUiState(errorMessage: "Please enter your phone number");
      return;
    }

    state = ForgetPasswordUiState(isLoading: true);

    // Format phone number to international standard if needed (e.g., +92XXXXXXXXX)
    String formattedPhone = mobileNumber.trim();
    if (!formattedPhone.startsWith('+')) {
      formattedPhone = '+92${formattedPhone.replaceFirst(RegExp(r'^0'), '')}'; 
    }

    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: formattedPhone,
        verificationCompleted: (PhoneAuthCredential credential) async {
          // Auto-resolution handling if supported by device OS layers
        },
        verificationFailed: (FirebaseAuthException e) {
          state = ForgetPasswordUiState(errorMessage: e.message ?? "Verification failed");
        },
        codeSent: (String verificationId, int? resendToken) {
          state = ForgetPasswordUiState(
            codeSent: true, 
            verificationId: verificationId,
          );
        },
        codeAutoRetrievalTimeout: (String verificationId) {},
      );
    } catch (e) {
      state = ForgetPasswordUiState(errorMessage: e.toString());
    }
  }
}

final forgetPasswordViewModelProvider =
    StateNotifierProvider<ForgetPasswordViewModel, ForgetPasswordUiState>((ref) {
  return ForgetPasswordViewModel();
});