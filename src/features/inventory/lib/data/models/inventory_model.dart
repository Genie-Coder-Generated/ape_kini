import 'package:json_annotation/json_annotation.dart';
import 'package:inventory/domain/entities/inventory_entity.dart';
// import 'package:inventory/inventory.dart';

import 'package:product/domain/entities/product_snapshot_entity.dart';

import 'package:batch/domain/entities/batch_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Inventory entity from json and to json
part 'inventory_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class InventoryModel extends InventoryEntity {
  const InventoryModel({
    super.productId,
    super.batchId,
    super.binLocation,
    super.currentStock,
    super.reservedStock,
    super.availableStock,
    super.minStockLevel,
    super.reorderQuantity,
    super.branchPrice,
    super.isLowStock,
    super.isActive,
    super.lastSoldAt,
    super.lastRestockedAt,
    super.createdAt,
    super.updatedAt,
    super.product,
    super.batch,
  });

  factory InventoryModel.fromJson(Map<String, dynamic> json) =>
      _$InventoryModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$InventoryModelToJson(this);
}
