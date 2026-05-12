import 'package:dio/dio.dart';
import 'package:json_annotation/json_annotation.dart';

part 'createService.g.dart';

@JsonSerializable(explicitToJson: true)
class createServiceReq {

  final String name;
  final String description;
  final int price;
  final int duration;
  final String providerType;
  final String category;

  final List<AddOnReq> addOns;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final MultipartFile? image;

  createServiceReq({
    required this.name,
    required this.description,
    required this.price,
    required this.duration,
    required this.providerType,
    required this.category,
    required this.addOns,
    this.image,
  });

  factory createServiceReq.fromJson(Map<String, dynamic> json) =>
      _$createServiceReqFromJson(json);

  Map<String, dynamic> toJson() => _$createServiceReqToJson(this);
}

@JsonSerializable()
class AddOnReq {

  final String name;
  final int price;

  AddOnReq({
    required this.name,
    required this.price,
  });

  factory AddOnReq.fromJson(Map<String, dynamic> json) =>
      _$AddOnReqFromJson(json);

  Map<String, dynamic> toJson() => _$AddOnReqToJson(this);
}

@JsonSerializable(explicitToJson: true)
class CreateServiceResp {

  final int status;

  final String message;

  final ServiceDataResp data;

  CreateServiceResp({
    required this.status,
    required this.message,
    required this.data,
  });

  factory CreateServiceResp.fromJson(Map<String, dynamic> json) =>
      _$CreateServiceRespFromJson(json);

  Map<String, dynamic> toJson() =>
      _$CreateServiceRespToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ServiceDataResp {

  final String name;

  final String description;

  @JsonKey(name: "image_thumbnail")
  final String imageUrl;

  final String category;

  final int price;

  final int duration;

  final String providerType;

  final String providerId;

  final bool status;

  final List<AddOn> addOns;

  final bool isDeleted;

  @JsonKey(name: "_id")
  final String id;

  final String createdAt;

  final String updatedAt;

  @JsonKey(name: "__v", defaultValue: 0)
  final int v;

  ServiceDataResp({
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.category,
    required this.price,
    required this.duration,
    required this.providerType,
    required this.providerId,
    required this.status,
    required this.addOns,
    required this.isDeleted,
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.v = 0,
  });

  factory ServiceDataResp.fromJson(Map<String, dynamic> json) =>
      _$ServiceDataRespFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ServiceDataRespToJson(this);
}

@JsonSerializable()
class AddOn {

  final String name;

  final int price;

  @JsonKey(name: "_id")
  final String id;

  AddOn({
    required this.name,
    required this.price,
    required this.id,
  });

  factory AddOn.fromJson(Map<String, dynamic> json) =>
      _$AddOnFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AddOnToJson(this);
}