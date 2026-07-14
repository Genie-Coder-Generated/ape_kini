// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'earning_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EarningModel _$EarningModelFromJson(Map<String, dynamic> json) => EarningModel(
      deliveryId: json['deliveryId'] as String?,
      orderId: json['orderId'] as String?,
      id: json['id'] as String?,
      amount: json['amount'] as double?,
      processedAt: json['processedAt'] as DateTime?,
      createdAt: json['createdAt'] as DateTime?,
      earningType: json['earningType'] as EarningType?,
      status: json['status'] as EarningStatus?,
    );

Map<String, dynamic> _$EarningModelToJson(
  EarningModel instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('deliveryId', instance.deliveryId);

  writeNotNull('orderId', instance.orderId);

  writeNotNull('id', instance.id);

  writeNotNull('amount', instance.amount);

  writeNotNull('processedAt', instance.processedAt);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('earningType', instance.earningType);

  writeNotNull('status', instance.status);

  return val;
}
