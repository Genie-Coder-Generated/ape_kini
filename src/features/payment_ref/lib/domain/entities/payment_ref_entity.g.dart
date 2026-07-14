// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_ref_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentRefEntity _$PaymentRefEntityFromJson(
  Map<String, dynamic> json,
) =>
    PaymentRefEntity(
      id: json['id'] as String?,
      paymentId: json['paymentId'] as String?,
      referenceId: json['referenceId'] as String?,
      referenceLabel: json['referenceLabel'] as String?,
      amount: json['amount'] as double?,
      createdAt: json['createdAt'] as DateTime?,
      purpose: json['purpose'] as PaymentPurpose?,
      paymentStatus: json['paymentStatus'] as PaymentStatus?,
    );

Map<String, dynamic> _$PaymentRefEntityToJson(
  PaymentRefEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('paymentId', instance.paymentId);

  writeNotNull('referenceId', instance.referenceId);

  writeNotNull('referenceLabel', instance.referenceLabel);

  writeNotNull('amount', instance.amount);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('purpose', instance.purpose);

  writeNotNull('paymentStatus', instance.paymentStatus);

  return val;
}
