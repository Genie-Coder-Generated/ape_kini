// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_adjustment_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InventoryAdjustmentEntity _$InventoryAdjustmentEntityFromJson(
  Map<String, dynamic> json,
) =>
    InventoryAdjustmentEntity(
      id: json['id'] as String?,
      variantName: json['variantName'] as String?,
      batchNumber: json['batchNumber'] as String?,
      previousQuantity: json['previousQuantity'] as double?,
      adjustedQuantity: json['adjustedQuantity'] as double?,
      newQuantity: json['newQuantity'] as double?,
      unitCost: json['unitCost'] as double?,
      totalValue: json['totalValue'] as double?,
      createdAt: json['createdAt'] as DateTime?,
      product: json['product'] == null
          ? null
          : ProfileEntity.fromJson(
              json['product'] as Map<String, dynamic>,
            ),
      adjustedBy: json['adjustedBy'] == null
          ? null
          : ProfileEntity.fromJson(
              json['adjustedBy'] as Map<String, dynamic>,
            ),
      adjustmentType: json['adjustmentType'] as AdjustmentType?,
      reason: json['reason'] as AdjustmentReason?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$InventoryAdjustmentEntityToJson(
  InventoryAdjustmentEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('variantName', instance.variantName);

  writeNotNull('batchNumber', instance.batchNumber);

  writeNotNull('previousQuantity', instance.previousQuantity);

  writeNotNull('adjustedQuantity', instance.adjustedQuantity);

  writeNotNull('newQuantity', instance.newQuantity);

  writeNotNull('unitCost', instance.unitCost);

  writeNotNull('totalValue', instance.totalValue);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('product', instance.product);

  writeNotNull('adjustedBy', instance.adjustedBy);

  writeNotNull('adjustmentType', instance.adjustmentType);

  writeNotNull('reason', instance.reason);

  writeNotNull('notes', instance.notes);

  return val;
}
