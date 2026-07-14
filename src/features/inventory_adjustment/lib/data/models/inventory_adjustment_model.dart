import 'package:inventory_adjustment/data/enums/adjustment_type.dart';

import 'package:inventory_adjustment/data/enums/adjustment_reason.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:inventory_adjustment/domain/entities/inventory_adjustment_entity.dart';
// import 'package:inventory_adjustment/inventory_adjustment.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate InventoryAdjustment entity from json and to json
part 'inventory_adjustment_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class InventoryAdjustmentModel extends InventoryAdjustmentEntity {
  const InventoryAdjustmentModel({
    super.id,
    super.variantName,
    super.batchNumber,
    super.previousQuantity,
    super.adjustedQuantity,
    super.newQuantity,
    super.unitCost,
    super.totalValue,
    super.createdAt,
    super.product,
    super.adjustedBy,
    super.adjustmentType,
    super.reason,
    super.notes,
  });

  factory InventoryAdjustmentModel.fromJson(Map<String, dynamic> json) =>
      _$InventoryAdjustmentModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$InventoryAdjustmentModelToJson(this);
}
