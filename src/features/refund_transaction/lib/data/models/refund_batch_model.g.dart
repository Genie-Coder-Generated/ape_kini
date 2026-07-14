// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'refund_batch_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RefundBatchModel _$RefundBatchModelFromJson(Map<String, dynamic> json) =>
    RefundBatchModel(
      batchId: json['batchId'] as String?,
      quantityInBaseUnit: json['quantityInBaseUnit'] as double?,
      batchBaseUnitCost: json['batchBaseUnitCost'] as double?,
    );

Map<String, dynamic> _$RefundBatchModelToJson(
  RefundBatchModel instance,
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
