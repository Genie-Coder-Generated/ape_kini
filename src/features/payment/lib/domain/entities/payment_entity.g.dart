// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentEntity _$PaymentEntityFromJson(
  Map<String, dynamic> json,
) =>
    PaymentEntity(
      referenceId: json['referenceId'] as String?,
      id: json['id'] as String?,
      amount: json['amount'] as double?,
      createdAt: json['createdAt'] as DateTime?,
      paidAt: json['paidAt'] as DateTime?,
      shop: json['shop'] == null
          ? null
          : ProfileEntity.fromJson(
              json['shop'] as Map<String, dynamic>,
            ),
      paidBy: json['paidBy'] == null
          ? null
          : ProfileEntity.fromJson(
              json['paidBy'] as Map<String, dynamic>,
            ),
      sellerType: json['sellerType'] as SellerType?,
      purpose: json['purpose'] as PaymentPurpose?,
      paymentStatus: json['paymentStatus'] as PaymentStatus?,
      referenceLabel: json['referenceLabel'] as String?,
      currency: json['currency'] as String?,
      invoiceUrl: json['invoiceUrl'] as String?,
    );

Map<String, dynamic> _$PaymentEntityToJson(
  PaymentEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('referenceId', instance.referenceId);

  writeNotNull('id', instance.id);

  writeNotNull('amount', instance.amount);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('paidAt', instance.paidAt);

  writeNotNull('shop', instance.shop);

  writeNotNull('paidBy', instance.paidBy);

  writeNotNull('sellerType', instance.sellerType);

  writeNotNull('purpose', instance.purpose);

  writeNotNull('paymentStatus', instance.paymentStatus);

  writeNotNull('referenceLabel', instance.referenceLabel);

  writeNotNull('currency', instance.currency);

  writeNotNull('invoiceUrl', instance.invoiceUrl);

  return val;
}
