import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nikait_customer/data/model/otpVerifyReqResp.dart';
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

    OtpResp? otpResponse; //  store full response

  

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
     role = "salon#partner",
     required Function() onSuccess,
    
  }) async {


    try {
    //   FocusScope.of(context).unfocus();
      state = state.copyWith(isLoading: true, error: null);
        
    
    final response =  await _authRepository.verifyOtp(phone, countryCode, otp, role);

     if (response.response.statusCode == 200) {
        otpResponse = response.data;


         try {
    await _storage.saveTokens(
      accessToken: otpResponse?.accessToken,
   //   refreshToken: data.refreshToken,
    );
  } catch (e) {
    print("Storage Error: $e");
  }

        ///  SAFE NULL HANDLING
        final message = otpResponse?.message ?? "Success";
    
    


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
          "Server error: ${response.response.statusCode}",
        );
      }


   
    } 
    catch (e)  {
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