// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_category_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductCategoryEntity _$ProductCategoryEntityFromJson(
  Map<String, dynamic> json,
) =>
    ProductCategoryEntity(
      categoryId: json['categoryId'] as String?,
      id: json['id'] as String?,
      image: json['image'] as String?,
      name: json['name'] as String?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
    );

Map<String, dynamic> _$ProductCategoryEntityToJson(
  ProductCategoryEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('categoryId', instance.categoryId);

  writeNotNull('id', instance.id);

  writeNotNull('image', instance.image);

  writeNotNull('name', instance.name);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  return val;
}
