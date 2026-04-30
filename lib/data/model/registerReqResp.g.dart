// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registerReqResp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisReq _$RegisReqFromJson(Map<String, dynamic> json) => RegisReq(
  name: json['name'] as String,
  ownerName: json['ownerName'] as String,
  description: json['description'] as String,
  gstNumber: json['gstNumber'] as String,
  licenseNumber: json['licenseNumber'] as String,
  contact: Contact.fromJson(json['contact'] as Map<String, dynamic>),
  address: Address.fromJson(json['address'] as Map<String, dynamic>),
);

Map<String, dynamic> _$RegisReqToJson(RegisReq instance) => <String, dynamic>{
  'name': instance.name,
  'ownerName': instance.ownerName,
  'description': instance.description,
  'gstNumber': instance.gstNumber,
  'licenseNumber': instance.licenseNumber,
  'contact': instance.contact.toJson(),
  'address': instance.address.toJson(),
};

Contact _$ContactFromJson(Map<String, dynamic> json) => Contact(
  countryCode: json['countryCode'] as String,
  phone: json['phone'] as String,
  whatsapp: json['whatsapp'] as String,
  email: json['email'] as String,
);

Map<String, dynamic> _$ContactToJson(Contact instance) => <String, dynamic>{
  'countryCode': instance.countryCode,
  'phone': instance.phone,
  'whatsapp': instance.whatsapp,
  'email': instance.email,
};

Address _$AddressFromJson(Map<String, dynamic> json) => Address(
  street: json['street'] as String,
  city: json['city'] as String,
  pincode: json['pincode'] as String,
  location: Location.fromJson(json['location'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AddressToJson(Address instance) => <String, dynamic>{
  'street': instance.street,
  'city': instance.city,
  'pincode': instance.pincode,
  'location': instance.location,
};

Location _$LocationFromJson(Map<String, dynamic> json) => Location(
  type: json['type'] as String,
  coordinates: (json['coordinates'] as List<dynamic>)
      .map((e) => (e as num).toDouble())
      .toList(),
);

Map<String, dynamic> _$LocationToJson(Location instance) => <String, dynamic>{
  'type': instance.type,
  'coordinates': instance.coordinates,
};

RegisterResp _$RegisterRespFromJson(Map<String, dynamic> json) => RegisterResp(
  status: (json['status'] as num).toInt(),
  message: json['message'] as String,
  otp: (json['otp'] as num).toInt(),
);

Map<String, dynamic> _$RegisterRespToJson(RegisterResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'otp': instance.otp,
    };
