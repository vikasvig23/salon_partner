import 'package:json_annotation/json_annotation.dart';
part 'onboardingReqResp.g.dart';

@JsonSerializable(explicitToJson: true)
class OnboardingReq {
  final int step;
  final OnboardingData data;

  OnboardingReq({
    required this.step,
    required this.data,
  });

  factory OnboardingReq.fromJson(Map<String, dynamic> json) =>
      _$OnboardingReqFromJson(json);

  Map<String, dynamic> toJson() => _$OnboardingReqToJson(this);
}

@JsonSerializable(explicitToJson: true)
class OnboardingData {
  final Personal? personal;
  final Identification? identification;
  final EmergencyContact? emergencyContact;

  final Professional? professional;
  final bool? availability;

  OnboardingData({
    this.personal,
    this.identification,
    this.emergencyContact,
    this.professional,
    this.availability,
  });

  factory OnboardingData.fromJson(Map<String, dynamic> json) =>
      _$OnboardingDataFromJson(json);

  Map<String, dynamic> toJson() => _$OnboardingDataToJson(this);
}

@JsonSerializable()
class Personal {
  final String? gender;
  final String? dateOfBirth;
  final String? nationality;
  final String? profilePhoto;

  Personal({this.gender, this.dateOfBirth, this.nationality, this.profilePhoto});

  factory Personal.fromJson(Map<String, dynamic> json) =>
      _$PersonalFromJson(json);

  Map<String, dynamic> toJson() => _$PersonalToJson(this);
}

@JsonSerializable()
class Identification {
  final String? type;
  final String? idNumber;
  final String? documentUrl;

  Identification({this.type, this.idNumber, this.documentUrl});

  factory Identification.fromJson(Map<String, dynamic> json) =>
      _$IdentificationFromJson(json);

  Map<String, dynamic> toJson() => _$IdentificationToJson(this);
}

@JsonSerializable()
class EmergencyContact {
  final String? name;
  final String? phone;

  EmergencyContact({this.name, this.phone});

  factory EmergencyContact.fromJson(Map<String, dynamic> json) =>
      _$EmergencyContactFromJson(json);

  Map<String, dynamic> toJson() => _$EmergencyContactToJson(this);
}

@JsonSerializable()
class Professional {
  final int? experienceYears;
  final List<String>? expertiseAreas;
  final List<String>? languages;
  final List<String>? services;

  Professional({
    this.experienceYears,
    this.expertiseAreas,
    this.languages,
    this.services,
  });

  factory Professional.fromJson(Map<String, dynamic> json) =>
      _$ProfessionalFromJson(json);

  Map<String, dynamic> toJson() => _$ProfessionalToJson(this);
}

@JsonSerializable(explicitToJson: true)
class OnboardingResp {
  final int? status;
  final String? message;
  final int? onboardingStep;
  final bool? onboardingCompleted;
  final PartnerData? partner;

  OnboardingResp({
    this.status,
    this.message,
    this.onboardingStep,
    this.onboardingCompleted,
    this.partner,
  });

  factory OnboardingResp.fromJson(Map<String, dynamic> json) =>
      _$OnboardingRespFromJson(json);

  Map<String, dynamic> toJson() => _$OnboardingRespToJson(this);
}

@JsonSerializable(explicitToJson: true)
class PartnerData {
  final String? id;
  final String? name;
  final String? phone;
  final String? email;

  final bool? isVerified;
  final int? onboardingStep;
  final bool? onboardingCompleted;

  final String? profileStatus;
  final int? rating;
  final bool? availability;

  final Personal? personal;
  final Identification? identification;
  final EmergencyContact? emergencyContact;
  final Professional? professional;

  final AddressWrapper? address;
  final Location? location;

  PartnerData({
    this.id,
    this.name,
    this.phone,
    this.email,
    this.isVerified,
    this.onboardingStep,
    this.onboardingCompleted,
    this.profileStatus,
    this.rating,
    this.availability,
    this.personal,
    this.identification,
    this.emergencyContact,
    this.professional,
    this.address,
    this.location,
  });

  factory PartnerData.fromJson(Map<String, dynamic> json) =>
      _$PartnerDataFromJson(json);

  Map<String, dynamic> toJson() => _$PartnerDataToJson(this);
}

@JsonSerializable(explicitToJson: true)
class AddressWrapper {
  final PersonalAddress? current;
  final PersonalAddress? permanent;

  AddressWrapper({this.current, this.permanent});

  factory AddressWrapper.fromJson(Map<String, dynamic> json) =>
      _$AddressWrapperFromJson(json);

  Map<String, dynamic> toJson() => _$AddressWrapperToJson(this);
}

@JsonSerializable()
class PersonalAddress {
  final String? line1;
  final String? line2;
  final String? city;
  final String? state;
  final String? country;
  final String? pincode;

  PersonalAddress({
    this.line1,
    this.line2,
    this.city,
    this.state,
    this.country,
    this.pincode,
  });

  factory PersonalAddress.fromJson(Map<String, dynamic> json) =>
      _$PersonalAddressFromJson(json);

  Map<String, dynamic> toJson() => _$PersonalAddressToJson(this);
}

@JsonSerializable()
class Location {
  final String? type;
  final List<double>? coordinates;

  Location({this.type, this.coordinates});

  factory Location.fromJson(Map<String, dynamic> json) =>
      _$LocationFromJson(json);

  Map<String, dynamic> toJson() => _$LocationToJson(this);
}