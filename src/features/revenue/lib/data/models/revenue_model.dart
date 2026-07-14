import 'package:json_annotation/json_annotation.dart';
import 'package:revenue/domain/entities/revenue_entity.dart';
// import 'package:revenue/revenue.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Revenue entity from json and to json
part 'revenue_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class RevenueModel extends RevenueEntity {
  const RevenueModel({
    super.id,
    super.totalOrders,
    super.totalSalesCount,
    super.totalRefunds,
    super.grossRevenue,
    super.totalDiscount,
    super.vatCollected,
    super.totalPaid,
    super.netRevenue,
    super.totalCost,
    super.grossProfit,
    super.refundAmount,
    super.refundDiscount,
    super.refundVat,
    super.refundProfitLoss,
    super.finalRevenue,
    super.finalDiscount,
    super.finalVat,
    super.finalCost,
    super.netProfit,
    super.date,
    super.createdAt,
    super.updatedAt,
  });

  factory RevenueModel.fromJson(Map<String, dynamic> json) =>
      _$RevenueModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$RevenueModelToJson(this);
}
