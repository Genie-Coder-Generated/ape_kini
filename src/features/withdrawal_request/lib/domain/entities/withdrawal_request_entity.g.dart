// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'withdrawal_request_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WithdrawalRequestEntity _$WithdrawalRequestEntityFromJson(
  Map<String, dynamic> json,
) =>
    WithdrawalRequestEntity(
      id: json['id'] as String?,
      accountNumber: json['accountNumber'] as String?,
      amount: json['amount'] as double?,
      processedAt: json['processedAt'] as DateTime?,
      createdAt: json['createdAt'] as DateTime?,
      shop: json['shop'] == null
          ? null
          : ProfileEntity.fromJson(
              json['shop'] as Map<String, dynamic>,
            ),
      processedBy: json['processedBy'] == null
          ? null
          : ProfileEntity.fromJson(
              json['processedBy'] as Map<String, dynamic>,
            ),
      paymentMethod: json['paymentMethod'] as WithdrawalMethod?,
      status: json['status'] as WithdrawalStatus?,
    );

Map<String, dynamic> _$WithdrawalRequestEntityToJson(
  WithdrawalRequestEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('accountNumber', instance.accountNumber);

  writeNotNull('amount', instance.amount);

  writeNotNull('processedAt', instance.processedAt);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('shop', instance.shop);

  writeNotNull('processedBy', instance.processedBy);

  writeNotNull('paymentMethod', instance.paymentMethod);

  writeNotNull('status', instance.status);

  return val;
}
