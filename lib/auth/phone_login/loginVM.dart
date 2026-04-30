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

    this.phone = phone;               // ✅ store
    this.countryCode = countryCode;

    if(phone.isEmpty){

      AppUtils.showTopToast(
          context,
          message: "Please enter your phone number",
          bgColor: Colors.redAccent,
          icon: Icons.error,
        );
      
      state = state.copyWith(
        error: "Please enter your phone number",
      );
      return;
    }
  
   else if (phone.length < 10) {
      print("Please enter a valid phone number");
      AppUtils.showTopToast(
          context,
          message: "Please enter a valid phone number",
          bgColor: Colors.redAccent,
          icon: Icons.error,
        );
      
      state = state.copyWith(
        error: "Please enter a valid phone number",
      );
      return;
    }
    

    try {
    //   FocusScope.of(context).unfocus();
      state = state.copyWith(isLoading: true, error: null);
        
    
    final response =  await _authRepository.login(phone, countryCode);

      state = state.copyWith(
        isLoading: false,
        isSuccess: true,
      );

      final otp = response.otp;
      this.otp = otp;

          AppUtils.showTopToast(
      context,
      message: response.message,
      bgColor: Colors.green,
      icon: Icons.check_circle,
    );
      onSuccess();
    } catch (e) {
 String errorMessage = "An error occurred. Please try again.";
      if (e is DioException) {
      
      final data = e.response?.data;



      if (data != null && data is Map && data['message'] != null) {
        errorMessage = data['message'];
      }
    }
    
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
        
        isSuccess: false,
      );

          AppUtils.showTopToast(
      context,
      message: errorMessage,
      bgColor: Colors.red,
      icon: Icons.error,
    );
    }
  }
}