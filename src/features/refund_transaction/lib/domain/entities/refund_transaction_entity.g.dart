// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'refund_transaction_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RefundTransactionEntity _$RefundTransactionEntityFromJson(
  Map<String, dynamic> json,
) =>
    RefundTransactionEntity(
      sellTransactionId: json['sellTransactionId'] as String?,
      orderId: json['orderId'] as String?,
      productId: json['productId'] as String?,
      variantId: json['variantId'] as String?,
      batches: (json['batches'] as List<dynamic>?)
          ?.map((e) => RefundBatchEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      customerId: json['customerId'] as String?,
      sellerId: json['sellerId'] as String?,
      refundId: json['refundId'] as String?,
      quantityRefundedInSellingUnit:
          json['quantityRefundedInSellingUnit'] as double?,
      quantityRefundedInBaseUnit: json['quantityRefundedInBaseUnit'] as double?,
      refundSubtotal: json['refundSubtotal'] as double?,
      refundDiscount: json['refundDiscount'] as double?,
      refundVat: json['refundVat'] as double?,
      refundAmount: json['refundAmount'] as double?,
      profitReversed: json['profitReversed'] as double?,
      isRestocked: json['isRestocked'] as bool?,
      refundedAt: json['refundedAt'] as DateTime?,
      sellingUnit: json['sellingUnit'] == null
          ? null
          : SellingUnitEntity.fromJson(
              json['sellingUnit'] as Map<String, dynamic>,
            ),
      refundReason: json['refundReason'] as RefundReason?,
      comment: json['comment'] as String?,
    );

Map<String, dynamic> _$RefundTransactionEntityToJson(
  RefundTransactionEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('sellTransactionId', instance.sellTransactionId);

  writeNotNull('orderId', instance.orderId);

  writeNotNull('productId', instance.productId);

  writeNotNull('variantId', instance.variantId);

  writeNotNull(
    'batches',
    instance.batches?.map((e) => e.toJson()).toList(),
  );

  writeNotNull('customerId', instance.customerId);

  writeNotNull('sellerId', instance.sellerId);

  writeNotNull('refundId', instance.refundId);

  writeNotNull(
      'quantityRefundedInSellingUnit', instance.quantityRefundedInSellingUnit);

  writeNotNull(
      'quantityRefundedInBaseUnit', instance.quantityRefundedInBaseUnit);

  writeNotNull('refundSubtotal', instance.refundSubtotal);

  writeNotNull('refundDiscount', instance.refundDiscount);

  writeNotNull('refundVat', instance.refundVat);

  writeNotNull('refundAmount', instance.refundAmount);

  writeNotNull('profitReversed', instance.profitReversed);

  writeNotNull('isRestocked', instance.isRestocked);

  writeNotNull('refundedAt', instance.refundedAt);

  writeNotNull('sellingUnit', instance.sellingUnit);

  writeNotNull('refundReason', instance.refundReason);

  writeNotNull('comment', instance.comment);

  return val;
}
