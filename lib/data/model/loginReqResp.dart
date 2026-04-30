import 'package:json_annotation/json_annotation.dart';
part 'loginReqResp.g.dart';

@JsonSerializable()
class LoginReq { 
  final String phone;
  final String countryCode;


  LoginReq({
    required this.phone,
    required this.countryCode,
  });

  factory LoginReq.fromJson(Map<String, dynamic> json) => _$LoginReqFromJson(json);
  Map<String, dynamic> toJson() => _$LoginReqToJson(this);
}              


@JsonSerializable()
class LoginResp { 
  final String message;
  final String otp;
  


  LoginResp({
    required this.message,
    required this.otp,
  });

  factory LoginResp.fromJson(Map<String, dynamic> json) => _$LoginRespFromJson(json);
  Map<String, dynamic> toJson() => _$LoginRespToJson(this);
}                                     