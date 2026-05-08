import 'package:nikait_customer/data/model/createService.dart';
import 'package:nikait_customer/data/model/getCategories.dart';
import 'package:nikait_customer/data/model/getServiceResp.dart';
import 'package:nikait_customer/data/model/loginReqResp.dart';
import 'package:nikait_customer/data/model/onboardingReqResp.dart';
import 'package:nikait_customer/data/model/otpVerifyReqResp.dart';
import 'package:nikait_customer/data/model/partnerRegReqResp.dart';
import 'package:nikait_customer/data/model/registerReqResp.dart';

import 'package:retrofit/dio.dart';

import '../data/remote/api_client.dart';

class AuthRepository {
  final api = ApiClient.apiService;

  /// LOGIN
  Future<HttpResponse<LoginResp>> login(
      String phone, String countryCode) {
    return api.login(LoginReq(phone: phone, countryCode: countryCode));
  }

  /// REGISTER
  Future<HttpResponse<RegisterResp>> register(
    String name,
    String ownerName,
    String description,
    String gstNumber,
    String licenseNumber,
    Contact contact,
    Address address,
  ) {
    final req = RegisReq(
      name: name,
      ownerName: ownerName,
      description: description,
      gstNumber: gstNumber,
      licenseNumber: licenseNumber,
      contact: contact,
      address: address,
    );

    return api.register(req); // ✅ PASS OBJECT
  }

  /// VERIFY OTP
  Future<HttpResponse<OtpResp>> verifyOtp(
      String phone, String countryCode, String otp, String role) {
    return api.verifyOtp(
      OtpReq(
        phone: phone,
        countryCode: countryCode,
        otp: otp,
        role: role,
      ),
    );
  }


  Future<HttpResponse<PartnerResp>> partnerRegister( String name, String email, String countryCode, 
                                 String phone,PartnerLoc location, PartnerAddress address) 
                                 {
                                    return api.partnerRegister(
                                      PartnerReq(
                                        name: name,
                                        email: email,
                                        countryCode: countryCode,
                                        phone: phone,
                                        location: location,
                                        address: address,
                                      ),
                                    );
                                 }


  Future<HttpResponse<OnboardingResp>> partnerOnboarding( int id, OnboardingData data) 
                                 {
                                    return api.partnerOnboarding(
                                      OnboardingReq(
                                        step: id,
                                        data: data,
                                      ),
                                    );
                                 }

 Future<HttpResponse<getCategoryResp>> getCategories() {
  return api.getCategories();
}                       

  Future<HttpResponse<CreateServiceResp>> createServiceApi( String name, String Disc, int price, int duration,
 String providerType, String category, List<AddOnReq> addOns) 
                                 {
                                    return api.createService(
                                      createServiceReq(
                                        name: name,
                                        description: Disc,
                                        price: price,
                                        duration: duration,
                                        providerType: providerType,
                                        category: category,
                                        addOns: addOns,
                                      ),
                                    );
                                 }


  Future<HttpResponse<GetServicesResp>> getServiceApi() {
  return api.getSalonServices();
}                                      
}