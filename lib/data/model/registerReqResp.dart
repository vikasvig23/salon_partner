import 'package:json_annotation/json_annotation.dart';
part 'registerReqResp.g.dart';



@JsonSerializable(explicitToJson: true)
class RegisReq {
  final String name;
  final String ownerName;
  final String description;
  final String gstNumber;
  final String licenseNumber;
  final Contact contact;
  final Address address;

  RegisReq({
    required this.name,
    required this.ownerName,
    required this.description,
    required this.gstNumber,
    required this.licenseNumber,
    required this.contact,
    required this.address,
  });

  factory RegisReq.fromJson(Map<String, dynamic> json) => _$RegisReqFromJson(json);
      

  Map<String, dynamic> toJson() => _$RegisReqToJson(this);
}

@JsonSerializable()
class Contact {
  final String countryCode;
  final String phone;
  final String whatsapp;
  final String email;

  Contact({
    required this.countryCode,
    required this.phone,
    required this.whatsapp,
    required this.email,
  });

  factory Contact.fromJson(Map<String, dynamic> json) =>
      _$ContactFromJson(json);

  Map<String, dynamic> toJson() => _$ContactToJson(this);
}

@JsonSerializable()
class Address {
  final String street;
  final String city;
  final String pincode;
  final Location location;

  Address({
    required this.street,
    required this.city,
    required this.pincode,
    required this.location,
  });

  factory Address.fromJson(Map<String, dynamic> json) =>
      _$AddressFromJson(json);

  Map<String, dynamic> toJson() => _$AddressToJson(this);
}

@JsonSerializable()
class Location {
  final String type;
  final List<double> coordinates;

  Location({
    required this.type,
    required this.coordinates,
  });

  factory Location.fromJson(Map<String, dynamic> json) =>
      _$LocationFromJson(json);

  Map<String, dynamic> toJson() => _$LocationToJson(this);
}          


@JsonSerializable()
class RegisterResp { 
  final int status;
  final String message;
   final int otp;


  RegisterResp({
    required this.status, 
    required this.message,
    required this.otp,
  });

  factory RegisterResp.fromJson(Map<String, dynamic> json) => _$RegisterRespFromJson(json);
  Map<String, dynamic> toJson() => _$RegisterRespToJson(this);
}                                     