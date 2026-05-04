// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'partnerRegReqResp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PartnerReq _$PartnerReqFromJson(Map<String, dynamic> json) => PartnerReq(
  name: json['name'] as String,
  countryCode: json['countryCode'] as String,
  phone: json['phone'] as String,
  email: json['email'] as String,
  location: PartnerLoc.fromJson(json['location'] as Map<String, dynamic>),
  address: PartnerAddress.fromJson(json['address'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PartnerReqToJson(PartnerReq instance) =>
    <String, dynamic>{
      'name': instance.name,
      'countryCode': instance.countryCode,
      'phone': instance.phone,
      'email': instance.email,
      'location': instance.location.toJson(),
      'address': instance.address.toJson(),
    };

PartnerLoc _$PartnerLocFromJson(Map<String, dynamic> json) => PartnerLoc(
  type: json['type'] as String,
  coordinates: (json['coordinates'] as List<dynamic>)
      .map((e) => (e as num).toDouble())
      .toList(),
);

Map<String, dynamic> _$PartnerLocToJson(PartnerLoc instance) =>
    <String, dynamic>{
      'type': instance.type,
      'coordinates': instance.coordinates,
    };

PartnerAddress _$PartnerAddressFromJson(Map<String, dynamic> json) =>
    PartnerAddress(
      current: AddressDetails.fromJson(json['current'] as Map<String, dynamic>),
      permanent: AddressDetails.fromJson(
        json['permanent'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$PartnerAddressToJson(PartnerAddress instance) =>
    <String, dynamic>{
      'current': instance.current.toJson(),
      'permanent': instance.permanent.toJson(),
    };

AddressDetails _$AddressDetailsFromJson(Map<String, dynamic> json) =>
    AddressDetails(
      line1: json['line1'] as String,
      line2: json['line2'] as String,
      city: json['city'] as String,
      state: json['state'] as String,
      country: json['country'] as String,
      pincode: json['pincode'] as String,
    );

Map<String, dynamic> _$AddressDetailsToJson(AddressDetails instance) =>
    <String, dynamic>{
      'line1': instance.line1,
      'line2': instance.line2,
      'city': instance.city,
      'state': instance.state,
      'country': instance.country,
      'pincode': instance.pincode,
    };

PartnerResp _$PartnerRespFromJson(Map<String, dynamic> json) => PartnerResp(
  status: (json['status'] as num).toInt(),
  message: json['message'] as String,
  partnerId: json['partnerId'] as String,
  otp: (json['otp'] as num).toInt(),
);

Map<String, dynamic> _$PartnerRespToJson(PartnerResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'partnerId': instance.partnerId,
      'otp': instance.otp,
    };
