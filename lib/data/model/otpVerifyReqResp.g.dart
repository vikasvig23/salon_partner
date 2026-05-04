// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otpVerifyReqResp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OtpReq _$OtpReqFromJson(Map<String, dynamic> json) => OtpReq(
  phone: json['phone'] as String,
  countryCode: json['countryCode'] as String,
  otp: json['otp'] as String,
  role: json['role'] as String,
);

Map<String, dynamic> _$OtpReqToJson(OtpReq instance) => <String, dynamic>{
  'phone': instance.phone,
  'countryCode': instance.countryCode,
  'otp': instance.otp,
  'role': instance.role,
};

OtpResp _$OtpRespFromJson(Map<String, dynamic> json) => OtpResp(
  status: (json['status'] as num?)?.toInt(),
  message: json['message'] as String?,
  accessToken: json['accessToken'] as String?,
  salon: json['salon'] == null
      ? null
      : Salon.fromJson(json['salon'] as Map<String, dynamic>),
  partner: json['partner'] == null
      ? null
      : Partner.fromJson(json['partner'] as Map<String, dynamic>),
);

Map<String, dynamic> _$OtpRespToJson(OtpResp instance) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'accessToken': instance.accessToken,
  'salon': instance.salon?.toJson(),
  'partner': instance.partner?.toJson(),
};

Salon _$SalonFromJson(Map<String, dynamic> json) => Salon(
  id: json['id'] as String?,
  name: json['name'] as String?,
  role: json['role'] as String?,
  isVerified: json['isVerified'] as bool?,
);

Map<String, dynamic> _$SalonToJson(Salon instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'role': instance.role,
  'isVerified': instance.isVerified,
};

Partner _$PartnerFromJson(Map<String, dynamic> json) => Partner(
  id: json['id'] as String?,
  name: json['name'] as String?,
  phone: json['phone'] as String?,
  email: json['email'] as String?,
  role: json['role'] as String?,
  isVerified: json['isVerified'] as bool?,
  onboardingStep: (json['onboardingStep'] as num?)?.toInt(),
  onboardingCompleted: json['onboardingCompleted'] as bool?,
);

Map<String, dynamic> _$PartnerToJson(Partner instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'phone': instance.phone,
  'email': instance.email,
  'role': instance.role,
  'isVerified': instance.isVerified,
  'onboardingStep': instance.onboardingStep,
  'onboardingCompleted': instance.onboardingCompleted,
};
