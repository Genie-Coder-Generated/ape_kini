// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sell_transaction_batch_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SellTransactionBatchEntity _$SellTransactionBatchEntityFromJson(
  Map<String, dynamic> json,
) =>
    SellTransactionBatchEntity(
      batchId: json['batchId'] as String?,
      quantitySoldInBaseUnit: json['quantitySoldInBaseUnit'] as String?,
      batchBaseUnitCost: json['batchBaseUnitCost'] as String?,
    );

Map<String, dynamic> _$SellTransactionBatchEntityToJson(
  SellTransactionBatchEntity instance,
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
