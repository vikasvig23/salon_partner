import 'package:json_annotation/json_annotation.dart';
part 'otpVerifyReqResp.g.dart';

@JsonSerializable()
class OtpReq { 
  final String phone;
  final String countryCode;
  final String otp;
  final String role;


  OtpReq({
    required this.phone,
    required this.countryCode,
    required this.otp,
    required this.role,
  });

  factory OtpReq.fromJson(Map<String, dynamic> json) => _$OtpReqFromJson(json);
  Map<String, dynamic> toJson() => _$OtpReqToJson(this);
}              


@JsonSerializable(explicitToJson: true)
class OtpResp {
  final int status;
  final String message;
  final String accessToken;
  final Salon salon;

  OtpResp({
    required this.status,
    required this.message,
    required this.accessToken,
    required this.salon,
  });

  factory OtpResp.fromJson(Map<String, dynamic> json) =>
      _$OtpRespFromJson(json);

  Map<String, dynamic> toJson() => _$OtpRespToJson(this);
}

@JsonSerializable()
class Salon {
  final String id;
  final String name;
  final String role;
  final bool isVerified;

  Salon({
    required this.id,
    required this.name,
    required this.role,
    required this.isVerified,
  });

  factory Salon.fromJson(Map<String, dynamic> json) =>
      _$SalonFromJson(json);

  Map<String, dynamic> toJson() => _$SalonToJson(this);
}