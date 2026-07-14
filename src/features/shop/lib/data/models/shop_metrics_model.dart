import 'package:json_annotation/json_annotation.dart';
import 'package:shop/domain/entities/shop_metrics_entity.dart';
// import 'package:shop/shop.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Shop entity from json and to json
part 'shop_metrics_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ShopMetricsModel extends ShopMetricsEntity {
  const ShopMetricsModel({
    super.totalOrders,
    super.completedOrders,
    super.cancelledOrders,
    super.totalRevenue,
    super.totalDue,
    super.totalProducts,
    super.totalStaffs,
    super.storageUsedMB,
    super.lastOrderAt,
    super.lastUpdated,
  });

  factory ShopMetricsModel.fromJson(Map<String, dynamic> json) =>
      _$ShopMetricsModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ShopMetricsModelToJson(this);
}
