// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loginReqResp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginReq _$LoginReqFromJson(Map<String, dynamic> json) => LoginReq(
  phone: json['phone'] as String,
  countryCode: json['countryCode'] as String,
);

Map<String, dynamic> _$LoginReqToJson(LoginReq instance) => <String, dynamic>{
  'phone': instance.phone,
  'countryCode': instance.countryCode,
};

LoginResp _$LoginRespFromJson(Map<String, dynamic> json) =>
    LoginResp(message: json['message'] as String, otp: json['otp'] as String);

Map<String, dynamic> _$LoginRespToJson(LoginResp instance) => <String, dynamic>{
  'message': instance.message,
  'otp': instance.otp,
};
