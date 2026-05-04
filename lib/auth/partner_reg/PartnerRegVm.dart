import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nikait_customer/data/model/partnerRegReqResp.dart';
import 'package:nikait_customer/data/model/registerReqResp.dart';
import 'package:nikait_customer/repository/authRepository.dart';
import 'package:nikait_customer/utils/UiState.dart';
import 'package:nikait_customer/utils/Utility.dart';



final partnerRegVmProvider = StateNotifierProvider<Partnerregvm, UiState>(
  (ref) => Partnerregvm(),
);

class Partnerregvm extends StateNotifier<UiState> {
  final _authRepository = AuthRepository();
  String phone = '';
  String countryCode = '';

  Partnerregvm() : super(const UiState());


 

  Future<void> partnerReg({
     required BuildContext context,
    required String name,
    required String email,
    required String contryCode,
    required String phone,
     required PartnerLoc location,
     required PartnerAddress address,

    required Function() onSuccess,
    
  }) async {
    this.phone = phone;
    this.countryCode = contryCode;


    try {
    //   FocusScope.of(context).unfocus();
      state = state.copyWith(isLoading: true, error: null);
        
    
    final response =  await _authRepository.partnerRegister(
      name,
      email,
      contryCode,
      phone,
      location,
      address
    );


      if (response.response.statusCode == 200) {
        final data = response.data;

        ///  SAFE NULL HANDLING
        final message = data.message ?? "Success";
      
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


      onSuccess();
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