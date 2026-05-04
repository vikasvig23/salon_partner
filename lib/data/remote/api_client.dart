import 'package:dio/dio.dart';
import 'package:nikait_customer/utils/secure_storage.dart';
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

     onRequest: (options, handler) async {
    final storage = SecureStorageService();
    final token = await storage.getAccessToken();

    const publicApis = [
      "api/auth/salon-login",
      "api/auth/verify-otp",
      "api/salon/onboard",
      "api/partner/register"
    ];

    final isPublic = publicApis.any(
      (path) => options.path.contains(path),
    );

    if (!isPublic && token != null) {
      options.headers["Authorization"] = "Bearer $token";
    }

    return handler.next(options);
  },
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
