import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:selling_unit_revenue/selling_unit_revenue.dart';

// Auto generate SellingUnitRevenue entity from json and to json
part 'selling_unit_revenue_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SellingUnitRevenueEntity extends Equatable {
  // todo! create your required fields

  final String? sellingUnitId;

  final String? id;

  @JsonKey(defaultValue: 0)
  final double? quantitySold;

  @JsonKey(defaultValue: 0)
  final double? revenue;

  @JsonKey(defaultValue: 0)
  final double? profit;

  final DateTime? date;

  const SellingUnitRevenueEntity({
    this.sellingUnitId,
    this.id,
    this.quantitySold,
    this.revenue,
    this.profit,
    this.date,
  });

  SellingUnitRevenueEntity copyWith({
    String? sellingUnitId,
    String? id,
    double? quantitySold,
    double? revenue,
    double? profit,
    DateTime? date,
  }) {
    return SellingUnitRevenueEntity(
      sellingUnitId: sellingUnitId ?? this.sellingUnitId,
      id: id ?? this.id,
      quantitySold: quantitySold ?? this.quantitySold,
      revenue: revenue ?? this.revenue,
      profit: profit ?? this.profit,
      date: date ?? this.date,
    );
  }

  factory SellingUnitRevenueEntity.fromJson(Map<String, dynamic> json) =>
      _$SellingUnitRevenueEntityFromJson(json);

  Map<String, dynamic> toJson() => _$SellingUnitRevenueEntityToJson(this);

  @override
  List<Object?> get props => [
        sellingUnitId,
        id,
        quantitySold,
        revenue,
        profit,
        date,
      ];
}
