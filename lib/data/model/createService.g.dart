// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'createService.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

createServiceReq _$createServiceReqFromJson(Map<String, dynamic> json) =>
    createServiceReq(
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toInt(),
      duration: (json['duration'] as num).toInt(),
      providerType: json['providerType'] as String,
      category: json['category'] as String,
      addOns: (json['addOns'] as List<dynamic>)
          .map((e) => AddOnReq.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$createServiceReqToJson(createServiceReq instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'price': instance.price,
      'duration': instance.duration,
      'providerType': instance.providerType,
      'category': instance.category,
      'addOns': instance.addOns.map((e) => e.toJson()).toList(),
    };

AddOnReq _$AddOnReqFromJson(Map<String, dynamic> json) => AddOnReq(
  name: json['name'] as String,
  price: (json['price'] as num).toInt(),
);

Map<String, dynamic> _$AddOnReqToJson(AddOnReq instance) => <String, dynamic>{
  'name': instance.name,
  'price': instance.price,
};

CreateServiceResp _$CreateServiceRespFromJson(Map<String, dynamic> json) =>
    CreateServiceResp(
      status: (json['status'] as num).toInt(),
      message: json['message'] as String,
      data: ServiceDataResp.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CreateServiceRespToJson(CreateServiceResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data.toJson(),
    };

ServiceDataResp _$ServiceDataRespFromJson(Map<String, dynamic> json) =>
    ServiceDataResp(
      name: json['name'] as String,
      description: json['description'] as String,
      imageUrl: json['image_thumbnail'] as String,
      category: json['category'] as String,
      price: (json['price'] as num).toInt(),
      duration: (json['duration'] as num).toInt(),
      providerType: json['providerType'] as String,
      providerId: json['providerId'] as String,
      status: json['status'] as bool,
      addOns: (json['addOns'] as List<dynamic>)
          .map((e) => AddOn.fromJson(e as Map<String, dynamic>))
          .toList(),
      isDeleted: json['isDeleted'] as bool,
      id: json['_id'] as String,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
      v: (json['__v'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ServiceDataRespToJson(ServiceDataResp instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'image_thumbnail': instance.imageUrl,
      'category': instance.category,
      'price': instance.price,
      'duration': instance.duration,
      'providerType': instance.providerType,
      'providerId': instance.providerId,
      'status': instance.status,
      'addOns': instance.addOns.map((e) => e.toJson()).toList(),
      'isDeleted': instance.isDeleted,
      '_id': instance.id,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      '__v': instance.v,
    };

AddOn _$AddOnFromJson(Map<String, dynamic> json) => AddOn(
  name: json['name'] as String,
  price: (json['price'] as num).toInt(),
  id: json['_id'] as String,
);

Map<String, dynamic> _$AddOnToJson(AddOn instance) => <String, dynamic>{
  'name': instance.name,
  'price': instance.price,
  '_id': instance.id,
};
