// viewmodels/auth_state.dart
class AuthUiState {
  final bool isLoading;
  final String? errorMessage;
  final bool isSuccess;

  AuthUiState({
    this.isLoading = false,
    this.errorMessage,
    this.isSuccess = false,
  });

  AuthUiState copyWith({
    bool? isLoading,
    String? errorMessage,
    bool? isSuccess,
  }) {
    return AuthUiState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}