import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:batch/batch.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

// Auto generate Batch entity from json and to json
part 'batch_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class BatchEntity extends Equatable {
  // todo! create your required fields

  final String? productId;

  final String? batchId;

  @JsonKey(defaultValue: 0)
  final double? purchaseQuantity;

  @JsonKey(defaultValue: 0)
  final double? purchaseCostTotal;

  @JsonKey(defaultValue: 0)
  final double? vatAmount;

  @JsonKey(defaultValue: 0)
  final double? transportCost;

  @JsonKey(defaultValue: 0)
  final double? handlingCost;

  @JsonKey(defaultValue: 0)
  final double? totalCost;

  @JsonKey(defaultValue: 0)
  final double? purchaseCostPerUnit;

  @JsonKey(defaultValue: 0)
  final double? baseUnitCost;

  @JsonKey(defaultValue: 0)
  final double? purchaseQuantityInBaseUnit;

  @JsonKey(defaultValue: 0)
  final double? remainingQuantityInBaseUnit;

  final DateTime? expiredDate;

  final DateTime? lastSoldAt;

  final DateTime? purchaseAt;

  final SellingUnitEntity? purchaseUnit;

  const BatchEntity({
    this.productId,
    this.batchId,
    this.purchaseQuantity,
    this.purchaseCostTotal,
    this.vatAmount,
    this.transportCost,
    this.handlingCost,
    this.totalCost,
    this.purchaseCostPerUnit,
    this.baseUnitCost,
    this.purchaseQuantityInBaseUnit,
    this.remainingQuantityInBaseUnit,
    this.expiredDate,
    this.lastSoldAt,
    this.purchaseAt,
    this.purchaseUnit,
  });

  BatchEntity copyWith({
    String? productId,
    String? batchId,
    double? purchaseQuantity,
    double? purchaseCostTotal,
    double? vatAmount,
    double? transportCost,
    double? handlingCost,
    double? totalCost,
    double? purchaseCostPerUnit,
    double? baseUnitCost,
    double? purchaseQuantityInBaseUnit,
    double? remainingQuantityInBaseUnit,
    DateTime? expiredDate,
    DateTime? lastSoldAt,
    DateTime? purchaseAt,
    SellingUnitEntity? purchaseUnit,
  }) {
    return BatchEntity(
      productId: productId ?? this.productId,
      batchId: batchId ?? this.batchId,
      purchaseQuantity: purchaseQuantity ?? this.purchaseQuantity,
      purchaseCostTotal: purchaseCostTotal ?? this.purchaseCostTotal,
      vatAmount: vatAmount ?? this.vatAmount,
      transportCost: transportCost ?? this.transportCost,
      handlingCost: handlingCost ?? this.handlingCost,
      totalCost: totalCost ?? this.totalCost,
      purchaseCostPerUnit: purchaseCostPerUnit ?? this.purchaseCostPerUnit,
      baseUnitCost: baseUnitCost ?? this.baseUnitCost,
      purchaseQuantityInBaseUnit:
          purchaseQuantityInBaseUnit ?? this.purchaseQuantityInBaseUnit,
      remainingQuantityInBaseUnit:
          remainingQuantityInBaseUnit ?? this.remainingQuantityInBaseUnit,
      expiredDate: expiredDate ?? this.expiredDate,
      lastSoldAt: lastSoldAt ?? this.lastSoldAt,
      purchaseAt: purchaseAt ?? this.purchaseAt,
      purchaseUnit: purchaseUnit ?? this.purchaseUnit,
    );
  }

  factory BatchEntity.fromJson(Map<String, dynamic> json) =>
      _$BatchEntityFromJson(json);

  Map<String, dynamic> toJson() => _$BatchEntityToJson(this);

  @override
  List<Object?> get props => [
        productId,
        batchId,
        purchaseQuantity,
        purchaseCostTotal,
        vatAmount,
        transportCost,
        handlingCost,
        totalCost,
        purchaseCostPerUnit,
        baseUnitCost,
        purchaseQuantityInBaseUnit,
        remainingQuantityInBaseUnit,
        expiredDate,
        lastSoldAt,
        purchaseAt,
        purchaseUnit,
      ];
}
