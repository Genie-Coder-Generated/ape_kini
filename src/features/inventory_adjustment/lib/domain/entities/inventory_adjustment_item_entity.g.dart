// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_adjustment_item_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InventoryAdjustmentItemEntity _$InventoryAdjustmentItemEntityFromJson(
  Map<String, dynamic> json,
) =>
    InventoryAdjustmentItemEntity(
      productId: json['productId'] as String?,
      variantId: json['variantId'] as String?,
      batchId: json['batchId'] as String?,
      productName: json['productName'] as String?,
      previousQuantity: json['previousQuantity'] as double?,
      adjustedQuantity: json['adjustedQuantity'] as double?,
      newQuantity: json['newQuantity'] as double?,
      unitCost: json['unitCost'] as double?,
    );

Map<String, dynamic> _$InventoryAdjustmentItemEntityToJson(
  InventoryAdjustmentItemEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('productId', instance.productId);

  writeNotNull('variantId', instance.variantId);

  writeNotNull('batchId', instance.batchId);

  writeNotNull('productName', instance.productName);

  writeNotNull('previousQuantity', instance.previousQuantity);

  writeNotNull('adjustedQuantity', instance.adjustedQuantity);

  writeNotNull('newQuantity', instance.newQuantity);

  writeNotNull('unitCost', instance.unitCost);

  return val;
}
