import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:revenue/revenue.dart';

// Auto generate Revenue entity from json and to json
part 'revenue_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class RevenueEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  @JsonKey(defaultValue: 0)
  final int? totalOrders;

  @JsonKey(defaultValue: 0)
  final int? totalSalesCount;

  @JsonKey(defaultValue: 0)
  final int? totalRefunds;

  @JsonKey(defaultValue: 0)
  final double? grossRevenue;

  @JsonKey(defaultValue: 0)
  final double? totalDiscount;

  @JsonKey(defaultValue: 0)
  final double? vatCollected;

  @JsonKey(defaultValue: 0)
  final double? totalPaid;

  @JsonKey(defaultValue: 0)
  final double? netRevenue;

  @JsonKey(defaultValue: 0)
  final double? totalCost;

  @JsonKey(defaultValue: 0)
  final double? grossProfit;

  @JsonKey(defaultValue: 0)
  final double? refundAmount;

  @JsonKey(defaultValue: 0)
  final double? refundDiscount;

  @JsonKey(defaultValue: 0)
  final double? refundVat;

  @JsonKey(defaultValue: 0)
  final double? refundProfitLoss;

  @JsonKey(defaultValue: 0)
  final double? finalRevenue;

  @JsonKey(defaultValue: 0)
  final double? finalDiscount;

  @JsonKey(defaultValue: 0)
  final double? finalVat;

  @JsonKey(defaultValue: 0)
  final double? finalCost;

  @JsonKey(defaultValue: 0)
  final double? netProfit;

  final DateTime? date;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  const RevenueEntity({
    this.id,
    this.totalOrders,
    this.totalSalesCount,
    this.totalRefunds,
    this.grossRevenue,
    this.totalDiscount,
    this.vatCollected,
    this.totalPaid,
    this.netRevenue,
    this.totalCost,
    this.grossProfit,
    this.refundAmount,
    this.refundDiscount,
    this.refundVat,
    this.refundProfitLoss,
    this.finalRevenue,
    this.finalDiscount,
    this.finalVat,
    this.finalCost,
    this.netProfit,
    this.date,
    this.createdAt,
    this.updatedAt,
  });

  RevenueEntity copyWith({
    String? id,
    int? totalOrders,
    int? totalSalesCount,
    int? totalRefunds,
    double? grossRevenue,
    double? totalDiscount,
    double? vatCollected,
    double? totalPaid,
    double? netRevenue,
    double? totalCost,
    double? grossProfit,
    double? refundAmount,
    double? refundDiscount,
    double? refundVat,
    double? refundProfitLoss,
    double? finalRevenue,
    double? finalDiscount,
    double? finalVat,
    double? finalCost,
    double? netProfit,
    DateTime? date,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RevenueEntity(
      id: id ?? this.id,
      totalOrders: totalOrders ?? this.totalOrders,
      totalSalesCount: totalSalesCount ?? this.totalSalesCount,
      totalRefunds: totalRefunds ?? this.totalRefunds,
      grossRevenue: grossRevenue ?? this.grossRevenue,
      totalDiscount: totalDiscount ?? this.totalDiscount,
      vatCollected: vatCollected ?? this.vatCollected,
      totalPaid: totalPaid ?? this.totalPaid,
      netRevenue: netRevenue ?? this.netRevenue,
      totalCost: totalCost ?? this.totalCost,
      grossProfit: grossProfit ?? this.grossProfit,
      refundAmount: refundAmount ?? this.refundAmount,
      refundDiscount: refundDiscount ?? this.refundDiscount,
      refundVat: refundVat ?? this.refundVat,
      refundProfitLoss: refundProfitLoss ?? this.refundProfitLoss,
      finalRevenue: finalRevenue ?? this.finalRevenue,
      finalDiscount: finalDiscount ?? this.finalDiscount,
      finalVat: finalVat ?? this.finalVat,
      finalCost: finalCost ?? this.finalCost,
      netProfit: netProfit ?? this.netProfit,
      date: date ?? this.date,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory RevenueEntity.fromJson(Map<String, dynamic> json) =>
      _$RevenueEntityFromJson(json);

  Map<String, dynamic> toJson() => _$RevenueEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        totalOrders,
        totalSalesCount,
        totalRefunds,
        grossRevenue,
        totalDiscount,
        vatCollected,
        totalPaid,
        netRevenue,
        totalCost,
        grossProfit,
        refundAmount,
        refundDiscount,
        refundVat,
        refundProfitLoss,
        finalRevenue,
        finalDiscount,
        finalVat,
        finalCost,
        netProfit,
        date,
        createdAt,
        updatedAt,
      ];
}
