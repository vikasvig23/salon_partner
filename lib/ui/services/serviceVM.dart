import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nikait_customer/data/model/createService.dart';
import 'package:nikait_customer/data/model/getCategories.dart';
import 'package:nikait_customer/data/model/getServiceResp.dart';
import 'package:nikait_customer/repository/authRepository.dart';
import 'package:nikait_customer/utils/UiState.dart';
import 'package:nikait_customer/utils/Utility.dart';


final serviceVMProvider = StateNotifierProvider<ServiceVM, UiState>((ref) {
  return ServiceVM();
});

class ServiceVM extends StateNotifier<UiState> {
  final _authRepository = AuthRepository();

  ServiceVM() : super(const UiState());

  /// STORE API DATA HERE
  List<ServiceData> categories = [];
   List<CategoryData>? services = [];

  Future<void> getCategories({
    required BuildContext context,
  }) async {
    try {
      state = state.copyWith(
        isLoading: true,
        error: null,
      );

      final response = await _authRepository.getCategories();

      if (response.response.statusCode == 200) {
        /// API DATA
        final data = response.data;

        /// SAVE LIST
        categories = data.data;

        print("Categories: ${categories.map((e) => e.name).toList()}");

        state = state.copyWith(
          isLoading: false,
          isSuccess: true,
        );
      } else {
        _handleApiError(
          context,
          "Server error: ${response.response.statusCode}",
        );
      }
    } catch (e) {
      _handleException(context, e);
    }
  }

  /// FIND CATEGORY NAME BY ID
  String getCategoryName(String id) {
    try {
      return categories.firstWhere((e) => e.id == id).name;
    } catch (e) {
      return "";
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



                       /////////////////  CREATE SERVICE ///////////////



  Future<void> postcreateService({
     required BuildContext context,
     required String name,
      required String description,                  
      required String category,
      required int price,   
      required int duration,
      providerType = "Salon",
       required List<AddOnReq> addOns,    
        required MultipartFile? image,
        
    // required OnboardingData data,
    

    required Function() onSuccess,
    
  }) async {



    try {
    //   FocusScope.of(context).unfocus();
      state = state.copyWith(isLoading: true, error: null);
        
    
    final response =  await _authRepository.createServiceApi(
      name,
      description,
      price,
      duration,
      providerType,
      category,
      addOns,
      image,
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



            //////////////////////////    GET SERVICES   /////////////////////////
            ///


 Future<void> getServices({
    required BuildContext context,
  }) async {
    try {
      state = state.copyWith(
        isLoading: true,
        error: null,
      );

      final response = await _authRepository.getServiceApi();

      if (response.response.statusCode == 200) {
        /// API DATA
        final data = response.data;

        /// SAVE LIST
        services = data.data;

        print("Services: ${services?.map((e) => e.name).toList()}");

        state = state.copyWith(
          isLoading: false,
          isSuccess: true,
        );
      } else {
        _handleApiError(
          context,
          "Server error: ${response.response.statusCode}",
        );
      }
    } catch (e) {
      _handleException(context, e);
    }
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
