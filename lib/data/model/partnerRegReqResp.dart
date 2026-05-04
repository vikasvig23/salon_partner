import 'package:json_annotation/json_annotation.dart';

part 'partnerRegReqResp.g.dart';

@JsonSerializable(explicitToJson: true)
class PartnerReq {
  final String name;
  final String countryCode;
  final String phone;
  final String email;
  final PartnerLoc location;
  final PartnerAddress address;

  PartnerReq({
    required this.name,
    required this.countryCode,
    required this.phone,
    required this.email,
    required this.location,
    required this.address,
  });

  factory PartnerReq.fromJson(Map<String, dynamic> json) =>
      _$PartnerReqFromJson(json);

  Map<String, dynamic> toJson() => _$PartnerReqToJson(this);
}

@JsonSerializable()
class PartnerLoc {
  final String type;
  final List<double> coordinates;

  PartnerLoc({
    required this.type,
    required this.coordinates,
  });

  factory PartnerLoc.fromJson(Map<String, dynamic> json) =>
      _$PartnerLocFromJson(json);

  Map<String, dynamic> toJson() => _$PartnerLocToJson(this);
}

@JsonSerializable(explicitToJson: true)
class PartnerAddress {
  final AddressDetails current;
  final AddressDetails permanent;

  PartnerAddress({
    required this.current,
    required this.permanent,
  });

  factory PartnerAddress.fromJson(Map<String, dynamic> json) =>
      _$PartnerAddressFromJson(json);

  Map<String, dynamic> toJson() => _$PartnerAddressToJson(this);
}

@JsonSerializable()
class AddressDetails {
  final String line1;
  final String line2;
  final String city;
  final String state;
  final String country;
  final String pincode;

  AddressDetails({
    required this.line1,
    required this.line2,
    required this.city,
    required this.state,
    required this.country,
    required this.pincode,
  });

  factory AddressDetails.fromJson(Map<String, dynamic> json) =>
      _$AddressDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$AddressDetailsToJson(this);
}



@JsonSerializable()
class PartnerResp {
  final int status;
  final String message;
  final String partnerId;
  final int otp;

  PartnerResp({
    required this.status,
    required this.message,
    required this.partnerId,
    required this.otp,
  });

  factory PartnerResp.fromJson(Map<String, dynamic> json) =>
      _$PartnerRespFromJson(json);

  Map<String, dynamic> toJson() => _$PartnerRespToJson(this);
}