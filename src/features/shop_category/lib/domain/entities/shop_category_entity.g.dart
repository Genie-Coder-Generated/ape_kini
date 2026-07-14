// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shop_category_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShopCategoryEntity _$ShopCategoryEntityFromJson(
  Map<String, dynamic> json,
) =>
    ShopCategoryEntity(
      id: json['id'] as String?,
      imgUrl: json['imgUrl'] as String?,
      name: json['name'] as String?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      businessType: json['businessType'] as BusinessType?,
    );

Map<String, dynamic> _$ShopCategoryEntityToJson(
  ShopCategoryEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('imgUrl', instance.imgUrl);

  writeNotNull('name', instance.name);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('businessType', instance.businessType);

  return val;
}
