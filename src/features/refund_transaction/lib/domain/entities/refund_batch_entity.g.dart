// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'refund_batch_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RefundBatchEntity _$RefundBatchEntityFromJson(
  Map<String, dynamic> json,
) =>
    RefundBatchEntity(
      batchId: json['batchId'] as String?,
      quantityInBaseUnit: json['quantityInBaseUnit'] as double?,
      batchBaseUnitCost: json['batchBaseUnitCost'] as double?,
    );

Map<String, dynamic> _$RefundBatchEntityToJson(
  RefundBatchEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('batchId', instance.batchId);

  writeNotNull('quantityInBaseUnit', instance.quantityInBaseUnit);

  writeNotNull('batchBaseUnitCost', instance.batchBaseUnitCost);

  return val;
}
