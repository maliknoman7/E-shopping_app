import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/legacy.dart' show StateNotifier, StateNotifierProvider;

// Ensure path is correct

class LoginUiState {
  final bool isLoading;
  final bool isSuccess;
  final bool userNotFound;
  final String? errorMessage;

  LoginUiState({
    this.isLoading = false,
    this.isSuccess = false,
    this.userNotFound = false,
    this.errorMessage,
  });

  LoginUiState copyWith({
    bool? isLoading,
    bool? isSuccess,
    bool? userNotFound,
    String? errorMessage,
  }) {
    return LoginUiState(
      isLoading: isLoading ?? this.isLoading,
      isSuccess: isSuccess ?? this.isSuccess,
      userNotFound: userNotFound ?? this.userNotFound,
      errorMessage: errorMessage,
    );
  }
}

class LoginViewModel extends StateNotifier<LoginUiState> {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  LoginViewModel() : super(LoginUiState());

  Future<void> loginWithMobile({
    required String mobileNumber,
    required String password,
  }) async {
    if (mobileNumber.trim().isEmpty || password.trim().isEmpty) {
      state = LoginUiState(errorMessage: "Please fill in all fields");
      return;
    }

    state = LoginUiState(isLoading: true);
    final String mockEmail = "${mobileNumber.trim()}@fradelspies.com";

    try {
      await _firebaseAuth.signInWithEmailAndPassword(
        email: mockEmail,
        password: password,
      );
      state = LoginUiState(isSuccess: true);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found' || e.code == 'invalid-credential') {
        // 'invalid-credential' handles cases where user doesn't exist or wrong combination
        state = LoginUiState(userNotFound: true);
      } else {
        state = LoginUiState(errorMessage: e.message ?? "An error occurred");
      }
    } catch (e) {
      state = LoginUiState(errorMessage: e.toString());
    }
  }
}

final loginViewModelProvider = StateNotifierProvider<LoginViewModel, LoginUiState>((ref) {
  return LoginViewModel();
});