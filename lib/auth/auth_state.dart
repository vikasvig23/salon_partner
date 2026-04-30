class AuthState {
  final bool isLoading;
  final String? email;
  final String? error;

  AuthState({
    this.isLoading = false,
    this.email,
    this.error,
  });

  AuthState copyWith({
    bool? isLoading,
    String? email,
    String? error,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      email: email ?? this.email,
      error: error,
    );
  }
}
