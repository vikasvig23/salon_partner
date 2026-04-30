import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nikait_customer/repository/authRepository.dart';
import 'package:nikait_customer/utils/UiState.dart';

import 'package:nikait_customer/utils/Utility.dart';
import 'package:nikait_customer/utils/secure_storage.dart';


final otpVerifyVMProvider = StateNotifierProvider<OtpVerifyVm, UiState>(
  (ref) => OtpVerifyVm(),
);

class OtpVerifyVm extends StateNotifier<UiState> {
  final _authRepository = AuthRepository();
  final _storage = SecureStorageService();

    String phone = '';
    String countryCode = '';
    String otp = '';
    String accessToken = '';
    String refreshToken = '';

  OtpVerifyVm() : super(const UiState());

 

 

  Future<void> OtpVerify({
     required BuildContext context,
     required String phone, 
     required String countryCode,
     required String otp,
     role = "salon",
     required Function() onSuccess,
    
  }) async {


    try {
    //   FocusScope.of(context).unfocus();
      state = state.copyWith(isLoading: true, error: null);
        
    
    final response =  await _authRepository.verifyOtp(phone, countryCode, otp, role);


      print("API SUCCESS: ${response.message}");

  /// ✅ SAVE TOKEN SAFELY
  try {
    await _storage.saveTokens(
      accessToken: response.accessToken,
      refreshToken: response.user.refreshToken,
    );
  } catch (e) {
    print("Storage Error: $e");
  }


      state = state.copyWith(
        isLoading: false,
        isSuccess: true,
      );



    //  await _storage.saveTokens(
    //     accessToken: response.accessToken,
    //     refreshToken: response.user.refreshToken,
    //   );

          AppUtils.showTopToast(
      context,
      message: response.message,
      bgColor: Colors.green,
      icon: Icons.check_circle,
    );
      onSuccess();
    } 
    catch (e) {
   
    
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
        
        isSuccess: false,
      );

          AppUtils.showTopToast(
      context,
      message: e.toString(),
      bgColor: Colors.red,
      icon: Icons.error,
    );
    }
  }
}