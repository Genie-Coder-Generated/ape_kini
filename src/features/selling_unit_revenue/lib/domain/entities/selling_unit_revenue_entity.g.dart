// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selling_unit_revenue_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SellingUnitRevenueEntity _$SellingUnitRevenueEntityFromJson(
  Map<String, dynamic> json,
) =>
    SellingUnitRevenueEntity(
      sellingUnitId: json['sellingUnitId'] as String?,
      id: json['id'] as String?,
      quantitySold: json['quantitySold'] as double?,
      revenue: json['revenue'] as double?,
      profit: json['profit'] as double?,
      date: json['date'] as DateTime?,
    );

Map<String, dynamic> _$SellingUnitRevenueEntityToJson(
  SellingUnitRevenueEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('sellingUnitId', instance.sellingUnitId);

  writeNotNull('id', instance.id);

  writeNotNull('quantitySold', instance.quantitySold);

  writeNotNull('revenue', instance.revenue);

  writeNotNull('profit', instance.profit);

  writeNotNull('date', instance.date);

  return val;
}
