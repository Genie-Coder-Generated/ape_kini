// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_transaction_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentTransactionEntity _$PaymentTransactionEntityFromJson(
  Map<String, dynamic> json,
) =>
    PaymentTransactionEntity(
      paymentId: json['paymentId'] as String?,
      id: json['id'] as String?,
      gatewayPaymentId: json['gatewayPaymentId'] as String?,
      senderNumber: json['senderNumber'] as String?,
      amount: json['amount'] as double?,
      gatewayFeeAmount: json['gatewayFeeAmount'] as double?,
      netReceivedAmount: json['netReceivedAmount'] as double?,
      attemptCount: json['attemptCount'] as int?,
      verifiedAt: json['verifiedAt'] as DateTime?,
      completedAt: json['completedAt'] as DateTime?,
      createdAt: json['createdAt'] as DateTime?,
      verifiedBy: json['verifiedBy'] == null
          ? null
          : ProfileEntity.fromJson(
              json['verifiedBy'] as Map<String, dynamic>,
            ),
      paymentMethod: json['paymentMethod'] as PaymentMethod?,
      gateway: json['gateway'] as PaymentGateway?,
      transactionStatus: json['transactionStatus'] as TransactionStatus?,
      verificationStatus: json['verificationStatus'] as VerificationStatus?,
      failureReason: json['failureReason'] as String?,
      rawResponse: json['rawResponse'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$PaymentTransactionEntityToJson(
  PaymentTransactionEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('paymentId', instance.paymentId);

  writeNotNull('id', instance.id);

  writeNotNull('gatewayPaymentId', instance.gatewayPaymentId);

  writeNotNull('senderNumber', instance.senderNumber);

  writeNotNull('amount', instance.amount);

  writeNotNull('gatewayFeeAmount', instance.gatewayFeeAmount);

  writeNotNull('netReceivedAmount', instance.netReceivedAmount);

  writeNotNull('attemptCount', instance.attemptCount);

  writeNotNull('verifiedAt', instance.verifiedAt);

  writeNotNull('completedAt', instance.completedAt);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('verifiedBy', instance.verifiedBy);

  writeNotNull('paymentMethod', instance.paymentMethod);

  writeNotNull('gateway', instance.gateway);

  writeNotNull('transactionStatus', instance.transactionStatus);

  writeNotNull('verificationStatus', instance.verificationStatus);

  writeNotNull('failureReason', instance.failureReason);

  writeNotNull('rawResponse', instance.rawResponse);

  return val;
}
