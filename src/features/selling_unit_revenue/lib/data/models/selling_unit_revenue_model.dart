import 'package:json_annotation/json_annotation.dart';
import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';
// import 'package:selling_unit_revenue/selling_unit_revenue.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate SellingUnitRevenue entity from json and to json
part 'selling_unit_revenue_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SellingUnitRevenueModel extends SellingUnitRevenueEntity {
  const SellingUnitRevenueModel({
    super.sellingUnitId,
    super.id,
    super.quantitySold,
    super.revenue,
    super.profit,
    super.date,
  });

  factory SellingUnitRevenueModel.fromJson(Map<String, dynamic> json) =>
      _$SellingUnitRevenueModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SellingUnitRevenueModelToJson(this);
}
