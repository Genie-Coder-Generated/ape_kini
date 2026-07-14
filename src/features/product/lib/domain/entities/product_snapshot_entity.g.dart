// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_snapshot_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductSnapshotEntity _$ProductSnapshotEntityFromJson(
  Map<String, dynamic> json,
) =>
    ProductSnapshotEntity(
      productId: json['productId'] as String?,
      productImage: json['productImage'] as String?,
      productName: json['productName'] as String?,
      brand: json['brand'] as String?,
      duration: json['duration'] as int?,
      variant: json['variant'] == null
          ? null
          : ProductVariantEntity.fromJson(
              json['variant'] as Map<String, dynamic>,
            ),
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
      productSubCategory: json['productSubCategory'] == null
          ? null
          : ProductSubCategoryEntity.fromJson(
              json['productSubCategory'] as Map<String, dynamic>,
            ),
      durationUnit: json['durationUnit'] == null
          ? null
          : UnitEntity.fromJson(
              json['durationUnit'] as Map<String, dynamic>,
            ),
      productType: json['productType'] as ProductType?,
    );

Map<String, dynamic> _$ProductSnapshotEntityToJson(
  ProductSnapshotEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('productId', instance.productId);

  writeNotNull('productImage', instance.productImage);

  writeNotNull('productName', instance.productName);

  writeNotNull('brand', instance.brand);

  writeNotNull('duration', instance.duration);

  writeNotNull('variant', instance.variant);

  writeNotNull('shopCategory', instance.shopCategory);

  writeNotNull('productCategory', instance.productCategory);

  writeNotNull('productSubCategory', instance.productSubCategory);

  writeNotNull('durationUnit', instance.durationUnit);

  writeNotNull('productType', instance.productType);

  return val;
}
