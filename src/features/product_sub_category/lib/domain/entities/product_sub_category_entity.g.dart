// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_sub_category_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductSubCategoryEntity _$ProductSubCategoryEntityFromJson(
  Map<String, dynamic> json,
) =>
    ProductSubCategoryEntity(
      subCategoryId: json['subCategoryId'] as String?,
      id: json['id'] as String?,
      image: json['image'] as String?,
      name: json['name'] as String?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
    );

Map<String, dynamic> _$ProductSubCategoryEntityToJson(
  ProductSubCategoryEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('subCategoryId', instance.subCategoryId);

  writeNotNull('id', instance.id);

  writeNotNull('image', instance.image);

  writeNotNull('name', instance.name);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  return val;
}
