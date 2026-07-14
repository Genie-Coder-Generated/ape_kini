// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_offer_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductOfferEntity _$ProductOfferEntityFromJson(
  Map<String, dynamic> json,
) =>
    ProductOfferEntity(
      id: json['id'] as String?,
      minUnitsToBuy: json['minUnitsToBuy'] as int?,
      freeUnits: json['freeUnits'] as int?,
      startDate: json['startDate'] as DateTime?,
      endDate: json['endDate'] as DateTime?,
      productId: json['productId'] as String?,
      productName: json['productName'] as String?,
      productImage: json['productImage'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$ProductOfferEntityToJson(
  ProductOfferEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('minUnitsToBuy', instance.minUnitsToBuy);

  writeNotNull('freeUnits', instance.freeUnits);

  writeNotNull('startDate', instance.startDate);

  writeNotNull('endDate', instance.endDate);

  writeNotNull('productId', instance.productId);

  writeNotNull('productName', instance.productName);

  writeNotNull('productImage', instance.productImage);

  writeNotNull('title', instance.title);

  writeNotNull('description', instance.description);

  return val;
}
