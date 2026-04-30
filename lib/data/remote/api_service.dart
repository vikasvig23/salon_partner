import 'dart:io';



import 'package:flutter/material.dart';
import 'package:nikait_customer/data/model/loginReqResp.dart';
import 'package:nikait_customer/data/model/otpVerifyReqResp.dart';
import 'package:nikait_customer/data/model/registerReqResp.dart';



import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';

part 'api_service.g.dart';

@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @POST("api/auth/salon-login")
Future<LoginResp> login(
  @Body() LoginReq request,
);

@POST("api/salon/onboard")
Future<RegisterResp> register(@Body() Map<String, dynamic> request);

@POST("api/auth/verify-otp")
  Future<OtpResp> verifyOtp(
  @Body() OtpReq request,
);

}

