// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:nikait_customer/utils/Utility.dart';

// void _handleException(BuildContext context, Object e,) {
//     String errorMessage = "Something went wrong";

//     if (e is DioException) {
//       final data = e.response?.data;

//       if (data is Map && data['message'] != null) {
//         errorMessage = data['message'];
//       } else if (e.response?.statusCode != null) {
//         errorMessage = "Error ${e.response?.statusCode}";
//       }
//     }

//     _handleApiError(context, errorMessage);
//   }

//   void _handleApiError(BuildContext context, String message) {
//     state = state.copyWith(
//       isLoading: false,
//       isSuccess: false,
//       error: message,
//     );

//     AppUtils.showTopToast(
//       context,
//       message: message,
//       bgColor: Colors.red,
//       icon: Icons.error,
//     );
//   }

//   void _showError(BuildContext context, String message) {
//     state = state.copyWith(error: message);

//     AppUtils.showTopToast(
//       context,
//       message: message,
//       bgColor: Colors.redAccent,
//       icon: Icons.error,
//     );
//   }
// }