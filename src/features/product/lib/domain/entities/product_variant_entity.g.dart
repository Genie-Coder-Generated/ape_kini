// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_variant_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductVariantEntity _$ProductVariantEntityFromJson(
  Map<String, dynamic> json,
) =>
    ProductVariantEntity(
      images: json['images'] as List<String>?,
      color: json['color'] as String?,
      id: json['id'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      size: json['size'] as String?,
      extraPrice: json['extraPrice'] as double?,
      isActive: json['isActive'] as bool?,
      stock: json['stock'] == null
          ? null
          : StockEntity.fromJson(
              json['stock'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$ProductVariantEntityToJson(
  ProductVariantEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('images', instance.images);

  writeNotNull('color', instance.color);

  writeNotNull('id', instance.id);

  writeNotNull('name', instance.name);

  writeNotNull('description', instance.description);

  writeNotNull('size', instance.size);

  writeNotNull('extraPrice', instance.extraPrice);

  writeNotNull('isActive', instance.isActive);

  writeNotNull('stock', instance.stock);

  return val;
}
