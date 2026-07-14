// GENERATED CODE - DO NOT MODIFY BY HAND

part of 're_payment_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RePaymentEntity _$RePaymentEntityFromJson(
  Map<String, dynamic> json,
) =>
    RePaymentEntity(
      transactionId: json['transactionId'] as String?,
      linkedDueId: json['linkedDueId'] as String?,
      id: json['id'] as String?,
      receiptUrl: json['receiptUrl'] as String?,
      note: json['note'] as String?,
      amount: json['amount'] as double?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      receivedBy: json['receivedBy'] == null
          ? null
          : StaffEntity.fromJson(
              json['receivedBy'] as Map<String, dynamic>,
            ),
      paymentMethod: json['paymentMethod'] as PaymentMethod?,
    );

Map<String, dynamic> _$RePaymentEntityToJson(
  RePaymentEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('transactionId', instance.transactionId);

  writeNotNull('linkedDueId', instance.linkedDueId);

  writeNotNull('id', instance.id);

  writeNotNull('receiptUrl', instance.receiptUrl);

  writeNotNull('note', instance.note);

  writeNotNull('amount', instance.amount);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('receivedBy', instance.receivedBy);

  writeNotNull('paymentMethod', instance.paymentMethod);

  return val;
}
