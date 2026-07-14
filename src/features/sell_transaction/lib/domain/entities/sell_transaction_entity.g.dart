// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sell_transaction_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SellTransactionEntity _$SellTransactionEntityFromJson(
  Map<String, dynamic> json,
) =>
    SellTransactionEntity(
      shopId: json['shopId'] as String?,
      orderId: json['orderId'] as String?,
      productId: json['productId'] as String?,
      variantId: json['variantId'] as String?,
      batches: (json['batches'] as List<dynamic>?)
          ?.map((e) =>
              SellTransactionBatchEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      transactionId: json['transactionId'] as String?,
      quantityInSellingUnit: json['quantityInSellingUnit'] as double?,
      quantitySoldInBaseUnit: json['quantitySoldInBaseUnit'] as double?,
      totalDiscount: json['totalDiscount'] as double?,
      offerFreeQuantity: json['offerFreeQuantity'] as int?,
      vatAmount: json['vatAmount'] as double?,
      grossRevenue: json['grossRevenue'] as double?,
      totalPaid: json['totalPaid'] as double?,
      totalCost: json['totalCost'] as double?,
      profit: json['profit'] as double?,
      soldAt: json['soldAt'] as DateTime?,
      sellingUnit: json['sellingUnit'] == null
          ? null
          : SellingUnitEntity.fromJson(
              json['sellingUnit'] as Map<String, dynamic>,
            ),
      customer: json['customer'] == null
          ? null
          : ProfileEntity.fromJson(
              json['customer'] as Map<String, dynamic>,
            ),
      seller: json['seller'] == null
          ? null
          : ProfileEntity.fromJson(
              json['seller'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$SellTransactionEntityToJson(
  SellTransactionEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('shopId', instance.shopId);

  writeNotNull('orderId', instance.orderId);

  writeNotNull('productId', instance.productId);

  writeNotNull('variantId', instance.variantId);

  writeNotNull(
    'batches',
    instance.batches?.map((e) => e.toJson()).toList(),
  );

  writeNotNull('transactionId', instance.transactionId);

  writeNotNull('quantityInSellingUnit', instance.quantityInSellingUnit);

  writeNotNull('quantitySoldInBaseUnit', instance.quantitySoldInBaseUnit);

  writeNotNull('totalDiscount', instance.totalDiscount);

  writeNotNull('offerFreeQuantity', instance.offerFreeQuantity);

  writeNotNull('vatAmount', instance.vatAmount);

  writeNotNull('grossRevenue', instance.grossRevenue);

  writeNotNull('totalPaid', instance.totalPaid);

  writeNotNull('totalCost', instance.totalCost);

  writeNotNull('profit', instance.profit);

  writeNotNull('soldAt', instance.soldAt);

  writeNotNull('sellingUnit', instance.sellingUnit);

  writeNotNull('customer', instance.customer);

  writeNotNull('seller', instance.seller);

  return val;
}
