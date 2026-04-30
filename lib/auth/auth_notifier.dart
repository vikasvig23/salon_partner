
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nikait_customer/auth/google_auth_service.dart';

import 'auth_state.dart';

final authProvider =
    StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(GoogleAuthRepo());
});

class AuthNotifier extends StateNotifier<AuthState> {
  final GoogleAuthRepo repository;

  AuthNotifier(this.repository) : super(AuthState());

  Future<void> signInWithGoogle() async {

    try {
      state = state.copyWith(isLoading: true);
      final user = await repository.signIn();

      if (user != null) {
        state = state.copyWith(
          isLoading: false,
          email: user.email,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          error: "Login cancelled",
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> logout() async {
    await repository.signOut();
    state = AuthState();
  }
}
