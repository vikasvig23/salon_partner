class UiState {
  final bool isLoading;
  final String? error;
  final bool isSuccess;

  const UiState({
    this.isLoading = false,
    this.error,
    this.isSuccess = false,
  });

  UiState copyWith({
    bool? isLoading,
    String? error,
    bool? isSuccess,
  }) {
    return UiState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}