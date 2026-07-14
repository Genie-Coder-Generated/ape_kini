// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_revenue_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductRevenueEntity _$ProductRevenueEntityFromJson(
  Map<String, dynamic> json,
) =>
    ProductRevenueEntity(
      unitWiseSales: (json['unitWiseSales'] as List<dynamic>?)
          ?.map((e) =>
              SellingUnitRevenueEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      id: json['id'] as String?,
      quantitySoldInBaseUnit: json['quantitySoldInBaseUnit'] as double?,
      totalTransactions: json['totalTransactions'] as int?,
      totalRefunds: json['totalRefunds'] as int?,
      totalRevenue: json['totalRevenue'] as double?,
      totalDiscount: json['totalDiscount'] as double?,
      totalPaid: json['totalPaid'] as double?,
      totalCost: json['totalCost'] as double?,
      totalProfit: json['totalProfit'] as double?,
      totalVat: json['totalVat'] as double?,
      refundAmount: json['refundAmount'] as double?,
      refundDiscount: json['refundDiscount'] as double?,
      refundVat: json['refundVat'] as double?,
      refundProfitLoss: json['refundProfitLoss'] as double?,
      finalRevenue: json['finalRevenue'] as double?,
      finalDiscount: json['finalDiscount'] as double?,
      finalVat: json['finalVat'] as double?,
      finalCost: json['finalCost'] as double?,
      finalProfit: json['finalProfit'] as double?,
      date: json['date'] as DateTime?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
    );

Map<String, dynamic> _$ProductRevenueEntityToJson(
  ProductRevenueEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull(
    'unitWiseSales',
    instance.unitWiseSales?.map((e) => e.toJson()).toList(),
  );

  writeNotNull('id', instance.id);

  writeNotNull('quantitySoldInBaseUnit', instance.quantitySoldInBaseUnit);

  writeNotNull('totalTransactions', instance.totalTransactions);

  writeNotNull('totalRefunds', instance.totalRefunds);

  writeNotNull('totalRevenue', instance.totalRevenue);

  writeNotNull('totalDiscount', instance.totalDiscount);

  writeNotNull('totalPaid', instance.totalPaid);

  writeNotNull('totalCost', instance.totalCost);

  writeNotNull('totalProfit', instance.totalProfit);

  writeNotNull('totalVat', instance.totalVat);

  writeNotNull('refundAmount', instance.refundAmount);

  writeNotNull('refundDiscount', instance.refundDiscount);

  writeNotNull('refundVat', instance.refundVat);

  writeNotNull('refundProfitLoss', instance.refundProfitLoss);

  writeNotNull('finalRevenue', instance.finalRevenue);

  writeNotNull('finalDiscount', instance.finalDiscount);

  writeNotNull('finalVat', instance.finalVat);

  writeNotNull('finalCost', instance.finalCost);

  writeNotNull('finalProfit', instance.finalProfit);

  writeNotNull('date', instance.date);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  return val;
}
