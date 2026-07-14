import 'package:json_annotation/json_annotation.dart';
import 'package:product_revenue/domain/entities/product_revenue_entity.dart';
// import 'package:product_revenue/product_revenue.dart';

import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate ProductRevenue entity from json and to json
part 'product_revenue_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ProductRevenueModel extends ProductRevenueEntity {
  const ProductRevenueModel({
    super.unitWiseSales,
    super.id,
    super.quantitySoldInBaseUnit,
    super.totalTransactions,
    super.totalRefunds,
    super.totalRevenue,
    super.totalDiscount,
    super.totalPaid,
    super.totalCost,
    super.totalProfit,
    super.totalVat,
    super.refundAmount,
    super.refundDiscount,
    super.refundVat,
    super.refundProfitLoss,
    super.finalRevenue,
    super.finalDiscount,
    super.finalVat,
    super.finalCost,
    super.finalProfit,
    super.date,
    super.createdAt,
    super.updatedAt,
  });

  factory ProductRevenueModel.fromJson(Map<String, dynamic> json) =>
      _$ProductRevenueModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ProductRevenueModelToJson(this);
}
