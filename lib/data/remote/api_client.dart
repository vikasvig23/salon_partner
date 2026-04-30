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
        onRequest: (options, handler) {
          // Example: attach token
          // options.headers["Authorization"] = "Bearer YOUR_TOKEN";
          return handler.next(options);
        },
        onError: (e, handler) {
          // Handle 401 / global errors here
          return handler.next(e);
        },
      ),
    ]);


  static final ApiService apiService = ApiService(_dio, 
    baseUrl: "https://salon-backend-theta.vercel.app/");
}
