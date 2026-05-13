import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nikait_customer/repository/authRepository.dart';
import 'package:nikait_customer/utils/UiState.dart';
import 'package:nikait_customer/utils/Utility.dart';

final loginViewModelProvider = StateNotifierProvider<Phoneloginvm, UiState>(
  (ref) => Phoneloginvm(),
);

class Phoneloginvm extends StateNotifier<UiState> {
  final _authRepository = AuthRepository();

  String phone = '';
  String countryCode = '';
  String otp = '';

  Phoneloginvm() : super(const UiState());

  Future<void> login({
    required BuildContext context,
    required String phone,
    required String countryCode,
    required Function() onSuccess,
  }) async {
    this.phone = phone;
    this.countryCode = countryCode;

    
    if (phone.isEmpty) {
      _showError(context, "Please enter your phone number");
      return;
    }

    if (phone.length < 10) {
      _showError(context, "Please enter a valid phone number");
      return;
    }

    try {
      state = state.copyWith(isLoading: true, error: null);

      final res = await _authRepository.login(phone, countryCode);

      ///  STATUS CODE CHECK (IMPORTANT)
      if (res.response.statusCode == 200) {
        final data = res.data;

        ///  SAFE NULL HANDLING
        final message = data.message ?? "Success";
        final otp = data.otp?.toString() ?? "";

        this.otp = otp;

          ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text("OTP: $otp"),
      backgroundColor: Colors.green,
      duration: const Duration(seconds: 10),
    ),
  );

        state = state.copyWith(
          isLoading: false,
          isSuccess: true,
        );

        AppUtils.showTopToast(
          context,
          message: message,
          bgColor: Colors.green,
          icon: Icons.check_circle,
        );

        onSuccess();
      } 
      
      else {
        ///  NON-200 RESPONSE
        _handleApiError(
          context,
          "Server error: ${res.response.statusCode}",
        );
      }
    } catch (e) {
      _handleException(context, e);
    }
  }

  ///  CLEAN ERROR HANDLER
  void _handleException(BuildContext context, Object e) {
    String errorMessage = "Something went wrong";

    if (e is DioException) {
      final data = e.response?.data;

      if (data is Map && data['message'] != null) {
        errorMessage = data['message'];
      } else if (e.response?.statusCode != null) {
        errorMessage = "Error ${e.response?.statusCode}";
      }
    }

    _handleApiError(context, errorMessage);
  }

  void _handleApiError(BuildContext context, String message) {
    state = state.copyWith(
      isLoading: false,
      isSuccess: false,
      error: message,
    );

    AppUtils.showTopToast(
      context,
      message: message,
      bgColor: Colors.red,
      icon: Icons.error,
    );
  }

  void _showError(BuildContext context, String message) {
    state = state.copyWith(error: message);

    AppUtils.showTopToast(
      context,
      message: message,
      bgColor: Colors.redAccent,
      icon: Icons.error,
    );
  }
}