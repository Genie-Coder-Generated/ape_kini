// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_item_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeliveryItemEntity _$DeliveryItemEntityFromJson(
  Map<String, dynamic> json,
) =>
    DeliveryItemEntity(
      productId: json['productId'] as String?,
      productName: json['productName'] as String?,
      unit: json['unit'] as String?,
      quantity: json['quantity'] as int?,
    );

Map<String, dynamic> _$DeliveryItemEntityToJson(
  DeliveryItemEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('productId', instance.productId);

  writeNotNull('productName', instance.productName);

  writeNotNull('unit', instance.unit);

  writeNotNull('quantity', instance.quantity);

  return val;
}
