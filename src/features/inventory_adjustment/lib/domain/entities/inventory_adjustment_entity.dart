import 'package:inventory_adjustment/data/enums/adjustment_type.dart';

import 'package:inventory_adjustment/data/enums/adjustment_reason.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:inventory_adjustment/inventory_adjustment.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

// Auto generate InventoryAdjustment entity from json and to json
part 'inventory_adjustment_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class InventoryAdjustmentEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  final String? variantName;

  final String? batchNumber;

  @JsonKey(defaultValue: 0)
  final double? previousQuantity;

  @JsonKey(defaultValue: 0)
  final double? adjustedQuantity;

  @JsonKey(defaultValue: 0)
  final double? newQuantity;

  @JsonKey(defaultValue: 0)
  final double? unitCost;

  @JsonKey(defaultValue: 0)
  final double? totalValue;

  final DateTime? createdAt;

  final ProfileEntity? product;

  final ProfileEntity? adjustedBy;

  final AdjustmentType? adjustmentType;

  final AdjustmentReason? reason;

  final String? notes;

  const InventoryAdjustmentEntity({
    this.id,
    this.variantName,
    this.batchNumber,
    this.previousQuantity,
    this.adjustedQuantity,
    this.newQuantity,
    this.unitCost,
    this.totalValue,
    this.createdAt,
    this.product,
    this.adjustedBy,
    this.adjustmentType,
    this.reason,
    this.notes,
  });

  InventoryAdjustmentEntity copyWith({
    String? id,
    String? variantName,
    String? batchNumber,
    double? previousQuantity,
    double? adjustedQuantity,
    double? newQuantity,
    double? unitCost,
    double? totalValue,
    DateTime? createdAt,
    ProfileEntity? product,
    ProfileEntity? adjustedBy,
    AdjustmentType? adjustmentType,
    AdjustmentReason? reason,
    String? notes,
  }) {
    return InventoryAdjustmentEntity(
      id: id ?? this.id,
      variantName: variantName ?? this.variantName,
      batchNumber: batchNumber ?? this.batchNumber,
      previousQuantity: previousQuantity ?? this.previousQuantity,
      adjustedQuantity: adjustedQuantity ?? this.adjustedQuantity,
      newQuantity: newQuantity ?? this.newQuantity,
      unitCost: unitCost ?? this.unitCost,
      totalValue: totalValue ?? this.totalValue,
      createdAt: createdAt ?? this.createdAt,
      product: product ?? this.product,
      adjustedBy: adjustedBy ?? this.adjustedBy,
      adjustmentType: adjustmentType ?? this.adjustmentType,
      reason: reason ?? this.reason,
      notes: notes ?? this.notes,
    );
  }

  factory InventoryAdjustmentEntity.fromJson(Map<String, dynamic> json) =>
      _$InventoryAdjustmentEntityFromJson(json);

  Map<String, dynamic> toJson() => _$InventoryAdjustmentEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        variantName,
        batchNumber,
        previousQuantity,
        adjustedQuantity,
        newQuantity,
        unitCost,
        totalValue,
        createdAt,
        product,
        adjustedBy,
        adjustmentType,
        reason,
        notes,
      ];
}
