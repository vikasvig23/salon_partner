
import 'package:nikait_customer/data/model/loginReqResp.dart';
import 'package:nikait_customer/data/model/otpVerifyReqResp.dart';
import 'package:nikait_customer/data/model/registerReqResp.dart';

import '../data/remote/api_client.dart';


class AuthRepository {
  final api = ApiClient.apiService;

Future login(String phone, String countryCode) {
    return api.login(LoginReq(phone: phone, countryCode: countryCode));
  }

Future register(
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

  return api.register(req.toJson()); // FORCE JSON
}

Future verifyOtp(String phone, String countryCode, String otp, String role) {
    return api.verifyOtp(OtpReq(phone: phone, countryCode: countryCode, otp: otp, role: role));
  }  
}