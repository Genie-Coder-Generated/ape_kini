import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:product_revenue/product_revenue.dart';

import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';

// Auto generate ProductRevenue entity from json and to json
part 'product_revenue_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ProductRevenueEntity extends Equatable {
  // todo! create your required fields

  final List<SellingUnitRevenueEntity>? unitWiseSales;

  final String? id;

  @JsonKey(defaultValue: 0)
  final double? quantitySoldInBaseUnit;

  @JsonKey(defaultValue: 0)
  final int? totalTransactions;

  @JsonKey(defaultValue: 0)
  final int? totalRefunds;

  @JsonKey(defaultValue: 0)
  final double? totalRevenue;

  @JsonKey(defaultValue: 0)
  final double? totalDiscount;

  @JsonKey(defaultValue: 0)
  final double? totalPaid;

  @JsonKey(defaultValue: 0)
  final double? totalCost;

  @JsonKey(defaultValue: 0)
  final double? totalProfit;

  @JsonKey(defaultValue: 0)
  final double? totalVat;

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
  final double? finalProfit;

  final DateTime? date;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  const ProductRevenueEntity({
    this.unitWiseSales,
    this.id,
    this.quantitySoldInBaseUnit,
    this.totalTransactions,
    this.totalRefunds,
    this.totalRevenue,
    this.totalDiscount,
    this.totalPaid,
    this.totalCost,
    this.totalProfit,
    this.totalVat,
    this.refundAmount,
    this.refundDiscount,
    this.refundVat,
    this.refundProfitLoss,
    this.finalRevenue,
    this.finalDiscount,
    this.finalVat,
    this.finalCost,
    this.finalProfit,
    this.date,
    this.createdAt,
    this.updatedAt,
  });

  ProductRevenueEntity copyWith({
    List<SellingUnitRevenueEntity>? unitWiseSales,
    String? id,
    double? quantitySoldInBaseUnit,
    int? totalTransactions,
    int? totalRefunds,
    double? totalRevenue,
    double? totalDiscount,
    double? totalPaid,
    double? totalCost,
    double? totalProfit,
    double? totalVat,
    double? refundAmount,
    double? refundDiscount,
    double? refundVat,
    double? refundProfitLoss,
    double? finalRevenue,
    double? finalDiscount,
    double? finalVat,
    double? finalCost,
    double? finalProfit,
    DateTime? date,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProductRevenueEntity(
      unitWiseSales: unitWiseSales ?? this.unitWiseSales,
      id: id ?? this.id,
      quantitySoldInBaseUnit:
          quantitySoldInBaseUnit ?? this.quantitySoldInBaseUnit,
      totalTransactions: totalTransactions ?? this.totalTransactions,
      totalRefunds: totalRefunds ?? this.totalRefunds,
      totalRevenue: totalRevenue ?? this.totalRevenue,
      totalDiscount: totalDiscount ?? this.totalDiscount,
      totalPaid: totalPaid ?? this.totalPaid,
      totalCost: totalCost ?? this.totalCost,
      totalProfit: totalProfit ?? this.totalProfit,
      totalVat: totalVat ?? this.totalVat,
      refundAmount: refundAmount ?? this.refundAmount,
      refundDiscount: refundDiscount ?? this.refundDiscount,
      refundVat: refundVat ?? this.refundVat,
      refundProfitLoss: refundProfitLoss ?? this.refundProfitLoss,
      finalRevenue: finalRevenue ?? this.finalRevenue,
      finalDiscount: finalDiscount ?? this.finalDiscount,
      finalVat: finalVat ?? this.finalVat,
      finalCost: finalCost ?? this.finalCost,
      finalProfit: finalProfit ?? this.finalProfit,
      date: date ?? this.date,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory ProductRevenueEntity.fromJson(Map<String, dynamic> json) =>
      _$ProductRevenueEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ProductRevenueEntityToJson(this);

  @override
  List<Object?> get props => [
        unitWiseSales,
        id,
        quantitySoldInBaseUnit,
        totalTransactions,
        totalRefunds,
        totalRevenue,
        totalDiscount,
        totalPaid,
        totalCost,
        totalProfit,
        totalVat,
        refundAmount,
        refundDiscount,
        refundVat,
        refundProfitLoss,
        finalRevenue,
        finalDiscount,
        finalVat,
        finalCost,
        finalProfit,
        date,
        createdAt,
        updatedAt,
      ];
}
