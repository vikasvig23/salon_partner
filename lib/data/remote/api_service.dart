import 'dart:io';
import 'package:flutter/material.dart';
import 'package:nikait_customer/data/model/createService.dart';
import 'package:nikait_customer/data/model/getCategories.dart';
import 'package:nikait_customer/data/model/getServiceResp.dart';
import 'package:nikait_customer/data/model/loginReqResp.dart';
import 'package:nikait_customer/data/model/onboardingReqResp.dart';
import 'package:nikait_customer/data/model/otpVerifyReqResp.dart';
import 'package:nikait_customer/data/model/partnerRegReqResp.dart';
import 'package:nikait_customer/data/model/registerReqResp.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';

part 'api_service.g.dart';

@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @POST("api/auth/salon-login")
Future<HttpResponse<LoginResp>> login(
  @Body() LoginReq request,
);

@POST("api/salon/onboard")
Future<HttpResponse<RegisterResp>> register(@Body() RegisReq request);

@POST("api/auth/verify-otp")
  Future<HttpResponse<OtpResp>> verifyOtp(
  @Body() OtpReq request,
);

@POST("api/partner/register") 
  Future<HttpResponse<PartnerResp>> partnerRegister(
  @Body() PartnerReq request,
);
    
@POST("api/partner/onboarding")
  Future<HttpResponse<OnboardingResp>> partnerOnboarding( 

  @Body() OnboardingReq request,
);  

@GET("api/categories/getCategories")
Future<HttpResponse<getCategoryResp>> getCategories();


@POST("api/services/createService")
  Future<HttpResponse<CreateServiceResp>> createService(
  @Body() createServiceReq request,
);  

@GET("api/services/getProviderServices")
Future<HttpResponse<GetServicesResp>> getSalonServices();
 }



//+916882265256