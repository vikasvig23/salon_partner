// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'getCategories.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

getCategoryResp _$getCategoryRespFromJson(Map<String, dynamic> json) =>
    getCategoryResp(
      status: (json['status'] as num).toInt(),
      data: (json['data'] as List<dynamic>)
          .map((e) => ServiceData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$getCategoryRespToJson(getCategoryResp instance) =>
    <String, dynamic>{'status': instance.status, 'data': instance.data};

ServiceData _$ServiceDataFromJson(Map<String, dynamic> json) => ServiceData(
  id: json['_id'] as String,
  name: json['name'] as String,
  imageUrl: json['image_url'] as String?,
  createdAt: json['created_at'] as String,
  v: (json['__v'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$ServiceDataToJson(ServiceData instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'image_url': instance.imageUrl,
      'created_at': instance.createdAt,
      '__v': instance.v,
    };
