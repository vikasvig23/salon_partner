import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';

part 'getCategories.g.dart';

@JsonSerializable()
class getCategoryResp {
  final int status;
  final List<ServiceData> data;

  getCategoryResp({
    required this.status,
    required this.data,
  });

  factory getCategoryResp.fromJson(Map<String, dynamic> json) =>
      _$getCategoryRespFromJson(json);

  Map<String, dynamic> toJson() => _$getCategoryRespToJson(this);
}

@JsonSerializable()
class ServiceData {
  @JsonKey(name: "_id")
  final String id;

  final String name;
  @JsonKey(name: "image_url")
  final String? imageUrl;

  @JsonKey(name: "created_at")
  final String createdAt;

 @JsonKey(name: "__v", defaultValue: 0)
final int v;

  ServiceData({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.createdAt,
    this.v = 0,
  });

  factory ServiceData.fromJson(Map<String, dynamic> json) =>
      _$ServiceDataFromJson(json);

  Map<String, dynamic> toJson() => _$ServiceDataToJson(this);
}