// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sell_transaction_batch_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SellTransactionBatchModel _$SellTransactionBatchModelFromJson(
        Map<String, dynamic> json) =>
    SellTransactionBatchModel(
      batchId: json['batchId'] as String?,
      quantitySoldInBaseUnit: json['quantitySoldInBaseUnit'] as String?,
      batchBaseUnitCost: json['batchBaseUnitCost'] as String?,
    );

Map<String, dynamic> _$SellTransactionBatchModelToJson(
  SellTransactionBatchModel instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('batchId', instance.batchId);

  writeNotNull('quantitySoldInBaseUnit', instance.quantitySoldInBaseUnit);

  writeNotNull('batchBaseUnitCost', instance.batchBaseUnitCost);

  return val;
}
