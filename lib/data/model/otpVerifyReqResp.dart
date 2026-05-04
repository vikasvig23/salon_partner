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
  final int? status;
  final String? message;
  final String? accessToken;

  final Salon? salon;     //  salon reg response
  final Partner? partner; //  partner reg response

  OtpResp({
    this.status,
    this.message,
    this.accessToken,
    this.salon,
    this.partner,
  });

  factory OtpResp.fromJson(Map<String, dynamic> json) =>
      _$OtpRespFromJson(json);

  Map<String, dynamic> toJson() => _$OtpRespToJson(this);
}

@JsonSerializable()
class Salon {
  final String? id;
  final String? name;
  final String? role;
  final bool? isVerified;

  Salon({
    this.id,
    this.name,
    this.role,
    this.isVerified,
  });

  factory Salon.fromJson(Map<String, dynamic> json) =>
      _$SalonFromJson(json);

  Map<String, dynamic> toJson() => _$SalonToJson(this);
}

@JsonSerializable()
class Partner {
  final String? id;
  final String? name;
  final String? phone;
  final String? email;
  final String? role;
  final bool? isVerified;
  final int? onboardingStep;
  final bool? onboardingCompleted;

  Partner({
    this.id,
    this.name,
    this.phone,
    this.email,
    this.role,
    this.isVerified,
    this.onboardingStep,
    this.onboardingCompleted,
  });

  factory Partner.fromJson(Map<String, dynamic> json) =>
      _$PartnerFromJson(json);

  Map<String, dynamic> toJson() => _$PartnerToJson(this);
}