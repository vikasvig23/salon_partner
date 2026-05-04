// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onboardingReqResp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OnboardingReq _$OnboardingReqFromJson(Map<String, dynamic> json) =>
    OnboardingReq(
      step: (json['step'] as num).toInt(),
      data: OnboardingData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OnboardingReqToJson(OnboardingReq instance) =>
    <String, dynamic>{'step': instance.step, 'data': instance.data.toJson()};

OnboardingData _$OnboardingDataFromJson(Map<String, dynamic> json) =>
    OnboardingData(
      personal: json['personal'] == null
          ? null
          : Personal.fromJson(json['personal'] as Map<String, dynamic>),
      identification: json['identification'] == null
          ? null
          : Identification.fromJson(
              json['identification'] as Map<String, dynamic>,
            ),
      emergencyContact: json['emergencyContact'] == null
          ? null
          : EmergencyContact.fromJson(
              json['emergencyContact'] as Map<String, dynamic>,
            ),
      professional: json['professional'] == null
          ? null
          : Professional.fromJson(json['professional'] as Map<String, dynamic>),
      availability: json['availability'] as bool?,
    );

Map<String, dynamic> _$OnboardingDataToJson(OnboardingData instance) =>
    <String, dynamic>{
      'personal': instance.personal?.toJson(),
      'identification': instance.identification?.toJson(),
      'emergencyContact': instance.emergencyContact?.toJson(),
      'professional': instance.professional?.toJson(),
      'availability': instance.availability,
    };

Personal _$PersonalFromJson(Map<String, dynamic> json) => Personal(
  gender: json['gender'] as String?,
  dateOfBirth: json['dateOfBirth'] as String?,
  nationality: json['nationality'] as String?,
  profilePhoto: json['profilePhoto'] as String?,
);

Map<String, dynamic> _$PersonalToJson(Personal instance) => <String, dynamic>{
  'gender': instance.gender,
  'dateOfBirth': instance.dateOfBirth,
  'nationality': instance.nationality,
  'profilePhoto': instance.profilePhoto,
};

Identification _$IdentificationFromJson(Map<String, dynamic> json) =>
    Identification(
      type: json['type'] as String?,
      idNumber: json['idNumber'] as String?,
      documentUrl: json['documentUrl'] as String?,
    );

Map<String, dynamic> _$IdentificationToJson(Identification instance) =>
    <String, dynamic>{
      'type': instance.type,
      'idNumber': instance.idNumber,
      'documentUrl': instance.documentUrl,
    };

EmergencyContact _$EmergencyContactFromJson(Map<String, dynamic> json) =>
    EmergencyContact(
      name: json['name'] as String?,
      phone: json['phone'] as String?,
    );

Map<String, dynamic> _$EmergencyContactToJson(EmergencyContact instance) =>
    <String, dynamic>{'name': instance.name, 'phone': instance.phone};

Professional _$ProfessionalFromJson(Map<String, dynamic> json) => Professional(
  experienceYears: (json['experienceYears'] as num?)?.toInt(),
  expertiseAreas: (json['expertiseAreas'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  languages: (json['languages'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  services: (json['services'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$ProfessionalToJson(Professional instance) =>
    <String, dynamic>{
      'experienceYears': instance.experienceYears,
      'expertiseAreas': instance.expertiseAreas,
      'languages': instance.languages,
      'services': instance.services,
    };

OnboardingResp _$OnboardingRespFromJson(Map<String, dynamic> json) =>
    OnboardingResp(
      status: (json['status'] as num?)?.toInt(),
      message: json['message'] as String?,
      onboardingStep: (json['onboardingStep'] as num?)?.toInt(),
      onboardingCompleted: json['onboardingCompleted'] as bool?,
      partner: json['partner'] == null
          ? null
          : PartnerData.fromJson(json['partner'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OnboardingRespToJson(OnboardingResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'onboardingStep': instance.onboardingStep,
      'onboardingCompleted': instance.onboardingCompleted,
      'partner': instance.partner?.toJson(),
    };

PartnerData _$PartnerDataFromJson(Map<String, dynamic> json) => PartnerData(
  id: json['id'] as String?,
  name: json['name'] as String?,
  phone: json['phone'] as String?,
  email: json['email'] as String?,
  isVerified: json['isVerified'] as bool?,
  onboardingStep: (json['onboardingStep'] as num?)?.toInt(),
  onboardingCompleted: json['onboardingCompleted'] as bool?,
  profileStatus: json['profileStatus'] as String?,
  rating: (json['rating'] as num?)?.toInt(),
  availability: json['availability'] as bool?,
  personal: json['personal'] == null
      ? null
      : Personal.fromJson(json['personal'] as Map<String, dynamic>),
  identification: json['identification'] == null
      ? null
      : Identification.fromJson(json['identification'] as Map<String, dynamic>),
  emergencyContact: json['emergencyContact'] == null
      ? null
      : EmergencyContact.fromJson(
          json['emergencyContact'] as Map<String, dynamic>,
        ),
  professional: json['professional'] == null
      ? null
      : Professional.fromJson(json['professional'] as Map<String, dynamic>),
  address: json['address'] == null
      ? null
      : AddressWrapper.fromJson(json['address'] as Map<String, dynamic>),
  location: json['location'] == null
      ? null
      : Location.fromJson(json['location'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PartnerDataToJson(PartnerData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'phone': instance.phone,
      'email': instance.email,
      'isVerified': instance.isVerified,
      'onboardingStep': instance.onboardingStep,
      'onboardingCompleted': instance.onboardingCompleted,
      'profileStatus': instance.profileStatus,
      'rating': instance.rating,
      'availability': instance.availability,
      'personal': instance.personal?.toJson(),
      'identification': instance.identification?.toJson(),
      'emergencyContact': instance.emergencyContact?.toJson(),
      'professional': instance.professional?.toJson(),
      'address': instance.address?.toJson(),
      'location': instance.location?.toJson(),
    };

AddressWrapper _$AddressWrapperFromJson(Map<String, dynamic> json) =>
    AddressWrapper(
      current: json['current'] == null
          ? null
          : PersonalAddress.fromJson(json['current'] as Map<String, dynamic>),
      permanent: json['permanent'] == null
          ? null
          : PersonalAddress.fromJson(json['permanent'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AddressWrapperToJson(AddressWrapper instance) =>
    <String, dynamic>{
      'current': instance.current?.toJson(),
      'permanent': instance.permanent?.toJson(),
    };

PersonalAddress _$PersonalAddressFromJson(Map<String, dynamic> json) =>
    PersonalAddress(
      line1: json['line1'] as String?,
      line2: json['line2'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      country: json['country'] as String?,
      pincode: json['pincode'] as String?,
    );

Map<String, dynamic> _$PersonalAddressToJson(PersonalAddress instance) =>
    <String, dynamic>{
      'line1': instance.line1,
      'line2': instance.line2,
      'city': instance.city,
      'state': instance.state,
      'country': instance.country,
      'pincode': instance.pincode,
    };

Location _$LocationFromJson(Map<String, dynamic> json) => Location(
  type: json['type'] as String?,
  coordinates: (json['coordinates'] as List<dynamic>?)
      ?.map((e) => (e as num).toDouble())
      .toList(),
);

Map<String, dynamic> _$LocationToJson(Location instance) => <String, dynamic>{
  'type': instance.type,
  'coordinates': instance.coordinates,
};
