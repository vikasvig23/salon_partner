import 'package:dio/dio.dart';
import 'api_service.dart';

class ApiClient {
  ApiClient._(); // private constructor (no instance)

  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "https://salon-backend-theta.vercel.app/", 
      // connectTimeout: const Duration(seconds: 30),
      // receiveTimeout: const Duration(seconds: 30),
      headers: {
        "Content-Type": "application/json",
      },
    ),
  )..interceptors.addAll([
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: false,
        responseBody: true,
        error: true,
      
      ),

      ///  Auth Interceptor (future ready)
   InterceptorsWrapper(
  onResponse: (response, handler) {
    print("✅ STATUS CODE: ${response.statusCode}");
    print("📦 RESPONSE: ${response.data}");
    return handler.next(response);
  },
  onError: (e, handler) {
    print("❌ ERROR CODE: ${e.response?.statusCode}");
    print("❌ ERROR DATA: ${e.response?.data}");
    return handler.next(e);
  },
),
    ]);


  static final ApiService apiService = ApiService(_dio, 
    baseUrl: "https://salon-backend-theta.vercel.app/");
}
