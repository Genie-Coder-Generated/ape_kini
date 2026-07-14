import 'package:json_annotation/json_annotation.dart';
import 'package:inventory_adjustment/domain/entities/inventory_adjustment_item_entity.dart';
// import 'package:inventory_adjustment/inventory_adjustment.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate InventoryAdjustment entity from json and to json
part 'inventory_adjustment_item_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class InventoryAdjustmentItemModel extends InventoryAdjustmentItemEntity {
  const InventoryAdjustmentItemModel({
    super.productId,
    super.variantId,
    super.batchId,
    super.productName,
    super.previousQuantity,
    super.adjustedQuantity,
    super.newQuantity,
    super.unitCost,
  });

  factory InventoryAdjustmentItemModel.fromJson(Map<String, dynamic> json) =>
      _$InventoryAdjustmentItemModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$InventoryAdjustmentItemModelToJson(this);
}
