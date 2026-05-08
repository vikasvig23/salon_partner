import 'package:json_annotation/json_annotation.dart';

part 'getServiceResp.g.dart';

@JsonSerializable()
class GetServicesResp {
  final int? status;
  final int? page;
  final int? limit;
  final int? total;
  final int? totalPages;
  final List<CategoryData>? data;

  GetServicesResp({
    this.status,
    this.page,
    this.limit,
    this.total,
    this.totalPages,
    this.data,
  });

  factory GetServicesResp.fromJson(Map<String, dynamic> json) =>
      _$GetServicesRespFromJson(json);

  Map<String, dynamic> toJson() => _$GetServicesRespToJson(this);
}

@JsonSerializable()
class CategoryData {
  @JsonKey(name: "_id")
  final String? id;

  final String? name;

  @JsonKey(name: "image_url")
  final String? imageUrl;

  final List<ServiceItem>? services;

  CategoryData({
    this.id,
    this.name,
    this.imageUrl,
    this.services,
  });

  factory CategoryData.fromJson(Map<String, dynamic> json) =>
      _$CategoryDataFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryDataToJson(this);
}

@JsonSerializable()
class ServiceItem {
  @JsonKey(name: "_id")
  final String? id;

  final String? name;
  final String? description;

  final ServiceCategory? category;

  final int? price;
  final int? duration;
  final String? providerType;
  final dynamic providerId;
  final bool? status;

  final List<ServiceAddOn>? addOns;

  final bool? isDeleted;
  final String? createdAt;
  final String? updatedAt;

  @JsonKey(name: "__v")
  final int? v;

  ServiceItem({
    this.id,
    this.name,
    this.description,
    this.category,
    this.price,
    this.duration,
    this.providerType,
    this.providerId,
    this.status,
    this.addOns,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory ServiceItem.fromJson(Map<String, dynamic> json) =>
      _$ServiceItemFromJson(json);

  Map<String, dynamic> toJson() => _$ServiceItemToJson(this);
}

@JsonSerializable()
class ServiceCategory {
  @JsonKey(name: "_id")
  final String? id;

  final String? name;

  @JsonKey(name: "image_url")
  final String? imageUrl;

  ServiceCategory({
    this.id,
    this.name,
    this.imageUrl,
  });

  factory ServiceCategory.fromJson(Map<String, dynamic> json) =>
      _$ServiceCategoryFromJson(json);

  Map<String, dynamic> toJson() => _$ServiceCategoryToJson(this);
}

@JsonSerializable()
class ServiceAddOn {
  @JsonKey(name: "_id")
  final String? id;

  final String? name;
  final int? price;

  ServiceAddOn({
    this.id,
    this.name,
    this.price,
  });

  factory ServiceAddOn.fromJson(Map<String, dynamic> json) =>
      _$ServiceAddOnFromJson(json);

  Map<String, dynamic> toJson() => _$ServiceAddOnToJson(this);
}