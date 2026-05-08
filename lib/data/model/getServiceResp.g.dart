// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'getServiceResp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetServicesResp _$GetServicesRespFromJson(Map<String, dynamic> json) =>
    GetServicesResp(
      status: (json['status'] as num?)?.toInt(),
      page: (json['page'] as num?)?.toInt(),
      limit: (json['limit'] as num?)?.toInt(),
      total: (json['total'] as num?)?.toInt(),
      totalPages: (json['totalPages'] as num?)?.toInt(),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => CategoryData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetServicesRespToJson(GetServicesResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'page': instance.page,
      'limit': instance.limit,
      'total': instance.total,
      'totalPages': instance.totalPages,
      'data': instance.data,
    };

CategoryData _$CategoryDataFromJson(Map<String, dynamic> json) => CategoryData(
  id: json['_id'] as String?,
  name: json['name'] as String?,
  imageUrl: json['image_url'] as String?,
  services: (json['services'] as List<dynamic>?)
      ?.map((e) => ServiceItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CategoryDataToJson(CategoryData instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'image_url': instance.imageUrl,
      'services': instance.services,
    };

ServiceItem _$ServiceItemFromJson(Map<String, dynamic> json) => ServiceItem(
  id: json['_id'] as String?,
  name: json['name'] as String?,
  description: json['description'] as String?,
  category: json['category'] == null
      ? null
      : ServiceCategory.fromJson(json['category'] as Map<String, dynamic>),
  price: (json['price'] as num?)?.toInt(),
  duration: (json['duration'] as num?)?.toInt(),
  providerType: json['providerType'] as String?,
  providerId: json['providerId'],
  status: json['status'] as bool?,
  addOns: (json['addOns'] as List<dynamic>?)
      ?.map((e) => ServiceAddOn.fromJson(e as Map<String, dynamic>))
      .toList(),
  isDeleted: json['isDeleted'] as bool?,
  createdAt: json['createdAt'] as String?,
  updatedAt: json['updatedAt'] as String?,
  v: (json['__v'] as num?)?.toInt(),
);

Map<String, dynamic> _$ServiceItemToJson(ServiceItem instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'category': instance.category,
      'price': instance.price,
      'duration': instance.duration,
      'providerType': instance.providerType,
      'providerId': instance.providerId,
      'status': instance.status,
      'addOns': instance.addOns,
      'isDeleted': instance.isDeleted,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      '__v': instance.v,
    };

ServiceCategory _$ServiceCategoryFromJson(Map<String, dynamic> json) =>
    ServiceCategory(
      id: json['_id'] as String?,
      name: json['name'] as String?,
      imageUrl: json['image_url'] as String?,
    );

Map<String, dynamic> _$ServiceCategoryToJson(ServiceCategory instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'image_url': instance.imageUrl,
    };

ServiceAddOn _$ServiceAddOnFromJson(Map<String, dynamic> json) => ServiceAddOn(
  id: json['_id'] as String?,
  name: json['name'] as String?,
  price: (json['price'] as num?)?.toInt(),
);

Map<String, dynamic> _$ServiceAddOnToJson(ServiceAddOn instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'price': instance.price,
    };
