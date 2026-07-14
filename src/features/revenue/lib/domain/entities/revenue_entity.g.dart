// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'revenue_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RevenueEntity _$RevenueEntityFromJson(
  Map<String, dynamic> json,
) =>
    RevenueEntity(
      id: json['id'] as String?,
      totalOrders: json['totalOrders'] as int?,
      totalSalesCount: json['totalSalesCount'] as int?,
      totalRefunds: json['totalRefunds'] as int?,
      grossRevenue: json['grossRevenue'] as double?,
      totalDiscount: json['totalDiscount'] as double?,
      vatCollected: json['vatCollected'] as double?,
      totalPaid: json['totalPaid'] as double?,
      netRevenue: json['netRevenue'] as double?,
      totalCost: json['totalCost'] as double?,
      grossProfit: json['grossProfit'] as double?,
      refundAmount: json['refundAmount'] as double?,
      refundDiscount: json['refundDiscount'] as double?,
      refundVat: json['refundVat'] as double?,
      refundProfitLoss: json['refundProfitLoss'] as double?,
      finalRevenue: json['finalRevenue'] as double?,
      finalDiscount: json['finalDiscount'] as double?,
      finalVat: json['finalVat'] as double?,
      finalCost: json['finalCost'] as double?,
      netProfit: json['netProfit'] as double?,
      date: json['date'] as DateTime?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
    );

Map<String, dynamic> _$RevenueEntityToJson(
  RevenueEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('totalOrders', instance.totalOrders);

  writeNotNull('totalSalesCount', instance.totalSalesCount);

  writeNotNull('totalRefunds', instance.totalRefunds);

  writeNotNull('grossRevenue', instance.grossRevenue);

  writeNotNull('totalDiscount', instance.totalDiscount);

  writeNotNull('vatCollected', instance.vatCollected);

  writeNotNull('totalPaid', instance.totalPaid);

  writeNotNull('netRevenue', instance.netRevenue);

  writeNotNull('totalCost', instance.totalCost);

  writeNotNull('grossProfit', instance.grossProfit);

  writeNotNull('refundAmount', instance.refundAmount);

  writeNotNull('refundDiscount', instance.refundDiscount);

  writeNotNull('refundVat', instance.refundVat);

  writeNotNull('refundProfitLoss', instance.refundProfitLoss);

  writeNotNull('finalRevenue', instance.finalRevenue);

  writeNotNull('finalDiscount', instance.finalDiscount);

  writeNotNull('finalVat', instance.finalVat);

  writeNotNull('finalCost', instance.finalCost);

  writeNotNull('netProfit', instance.netProfit);

  writeNotNull('date', instance.date);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  return val;
}
