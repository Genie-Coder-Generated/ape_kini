// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shop_metrics_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShopMetricsEntity _$ShopMetricsEntityFromJson(
  Map<String, dynamic> json,
) =>
    ShopMetricsEntity(
      totalOrders: json['totalOrders'] as int?,
      completedOrders: json['completedOrders'] as int?,
      cancelledOrders: json['cancelledOrders'] as int?,
      totalRevenue: json['totalRevenue'] as double?,
      totalDue: json['totalDue'] as double?,
      totalProducts: json['totalProducts'] as int?,
      totalStaffs: json['totalStaffs'] as int?,
      storageUsedMB: json['storageUsedMB'] as int?,
      lastOrderAt: json['lastOrderAt'] as DateTime?,
      lastUpdated: json['lastUpdated'] as DateTime?,
    );

Map<String, dynamic> _$ShopMetricsEntityToJson(
  ShopMetricsEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('totalOrders', instance.totalOrders);

  writeNotNull('completedOrders', instance.completedOrders);

  writeNotNull('cancelledOrders', instance.cancelledOrders);

  writeNotNull('totalRevenue', instance.totalRevenue);

  writeNotNull('totalDue', instance.totalDue);

  writeNotNull('totalProducts', instance.totalProducts);

  writeNotNull('totalStaffs', instance.totalStaffs);

  writeNotNull('storageUsedMB', instance.storageUsedMB);

  writeNotNull('lastOrderAt', instance.lastOrderAt);

  writeNotNull('lastUpdated', instance.lastUpdated);

  return val;
}
