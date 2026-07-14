// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductEntity _$ProductEntityFromJson(
  Map<String, dynamic> json,
) =>
    ProductEntity(
      productVariants: (json['productVariants'] as List<dynamic>?)
          ?.map((e) => ProductVariantEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      sellingMeasurements: (json['sellingMeasurements'] as List<dynamic>?)
          ?.map((e) =>
              SellingMeasurementEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      id: json['id'] as String?,
      imgUrl: json['imgUrl'] as String?,
      name: json['name'] as String?,
      barCode: json['barCode'] as String?,
      brand: json['brand'] as String?,
      vat: json['vat'] as double?,
      duration: json['duration'] as int?,
      ratingCount: json['ratingCount'] as int?,
      rating: json['rating'] as double?,
      isActive: json['isActive'] as bool?,
      isFeatured: json['isFeatured'] as bool?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      shopCategory: json['shopCategory'] == null
          ? null
          : ShopCategoryEntity.fromJson(
              json['shopCategory'] as Map<String, dynamic>,
            ),
      productCategory: json['productCategory'] == null
          ? null
          : ProductCategoryEntity.fromJson(
              json['productCategory'] as Map<String, dynamic>,
            ),
      durationUnit: json['durationUnit'] == null
          ? null
          : UnitEntity.fromJson(
              json['durationUnit'] as Map<String, dynamic>,
            ),
      sellingUnit: json['sellingUnit'] == null
          ? null
          : SellingUnitEntity.fromJson(
              json['sellingUnit'] as Map<String, dynamic>,
            ),
      productType: json['productType'] as ProductType?,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$ProductEntityToJson(
  ProductEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull(
    'productVariants',
    instance.productVariants?.map((e) => e.toJson()).toList(),
  );

  writeNotNull(
    'sellingMeasurements',
    instance.sellingMeasurements?.map((e) => e.toJson()).toList(),
  );

  writeNotNull('id', instance.id);

  writeNotNull('imgUrl', instance.imgUrl);

  writeNotNull('name', instance.name);

  writeNotNull('barCode', instance.barCode);

  writeNotNull('brand', instance.brand);

  writeNotNull('vat', instance.vat);

  writeNotNull('duration', instance.duration);

  writeNotNull('ratingCount', instance.ratingCount);

  writeNotNull('rating', instance.rating);

  writeNotNull('isActive', instance.isActive);

  writeNotNull('isFeatured', instance.isFeatured);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('shopCategory', instance.shopCategory);

  writeNotNull('productCategory', instance.productCategory);

  writeNotNull('durationUnit', instance.durationUnit);

  writeNotNull('sellingUnit', instance.sellingUnit);

  writeNotNull('productType', instance.productType);

  writeNotNull('description', instance.description);

  return val;
}
