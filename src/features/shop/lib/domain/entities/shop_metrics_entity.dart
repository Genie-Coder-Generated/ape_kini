import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:shop/shop.dart';

// Auto generate Shop entity from json and to json
part 'shop_metrics_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ShopMetricsEntity extends Equatable {
  // todo! create your required fields

  @JsonKey(defaultValue: 0)
  final int? totalOrders;

  @JsonKey(defaultValue: 0)
  final int? completedOrders;

  @JsonKey(defaultValue: 0)
  final int? cancelledOrders;

  @JsonKey(defaultValue: 0)
  final double? totalRevenue;

  @JsonKey(defaultValue: 0)
  final double? totalDue;

  @JsonKey(defaultValue: 0)
  final int? totalProducts;

  @JsonKey(defaultValue: 0)
  final int? totalStaffs;

  @JsonKey(defaultValue: 0)
  final int? storageUsedMB;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? lastOrderAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? lastUpdated;

  const ShopMetricsEntity({
    this.totalOrders,
    this.completedOrders,
    this.cancelledOrders,
    this.totalRevenue,
    this.totalDue,
    this.totalProducts,
    this.totalStaffs,
    this.storageUsedMB,
    this.lastOrderAt,
    this.lastUpdated,
  });

  ShopMetricsEntity copyWith({
    int? totalOrders,
    int? completedOrders,
    int? cancelledOrders,
    double? totalRevenue,
    double? totalDue,
    int? totalProducts,
    int? totalStaffs,
    int? storageUsedMB,
    DateTime? lastOrderAt,
    DateTime? lastUpdated,
  }) {
    return ShopMetricsEntity(
      totalOrders: totalOrders ?? this.totalOrders,
      completedOrders: completedOrders ?? this.completedOrders,
      cancelledOrders: cancelledOrders ?? this.cancelledOrders,
      totalRevenue: totalRevenue ?? this.totalRevenue,
      totalDue: totalDue ?? this.totalDue,
      totalProducts: totalProducts ?? this.totalProducts,
      totalStaffs: totalStaffs ?? this.totalStaffs,
      storageUsedMB: storageUsedMB ?? this.storageUsedMB,
      lastOrderAt: lastOrderAt ?? this.lastOrderAt,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  factory ShopMetricsEntity.fromJson(Map<String, dynamic> json) =>
      _$ShopMetricsEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ShopMetricsEntityToJson(this);

  @override
  List<Object?> get props => [
        totalOrders,
        completedOrders,
        cancelledOrders,
        totalRevenue,
        totalDue,
        totalProducts,
        totalStaffs,
        storageUsedMB,
        lastOrderAt,
        lastUpdated,
      ];
}
