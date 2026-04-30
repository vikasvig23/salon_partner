import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nikait_customer/data/model/registerReqResp.dart';
import 'package:nikait_customer/repository/authRepository.dart';
import 'package:nikait_customer/utils/UiState.dart';
import 'package:nikait_customer/utils/Utility.dart';



final registerViewModelProvider = StateNotifierProvider<Registervm, UiState>(
  (ref) => Registervm(),
);

class Registervm extends StateNotifier<UiState> {
  final _authRepository = AuthRepository();

  Registervm() : super(const UiState());

 

 

  Future<void> register({
     required BuildContext context,
    required String name,
    required String ownerName,
    required String description,
    required String gstNumber,
    required String licenseNumber,
    required Contact contact,
    required Address address,
    required Function() onSuccess,
    
  }) async {

    
    

    try {
    //   FocusScope.of(context).unfocus();
      state = state.copyWith(isLoading: true, error: null);
        
    
    final response =  await _authRepository.register(
      name,
      ownerName,
      description,
      gstNumber,
      licenseNumber,
      contact,
      address
    );

      state = state.copyWith(
        isLoading: false,
        isSuccess: true,
      );

          AppUtils.showTopToast(
      context,
      message: response.message,
      bgColor: Colors.green,
      icon: Icons.check_circle,
    );
      onSuccess();
    } catch (e) {

        print("ERROR TYPE: ${e.runtimeType}");
  print("ERROR: $e");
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