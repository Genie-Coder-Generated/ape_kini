import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:inventory/inventory.dart';

import 'package:product/domain/entities/product_snapshot_entity.dart';

import 'package:batch/domain/entities/batch_entity.dart';

// Auto generate Inventory entity from json and to json
part 'inventory_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class InventoryEntity extends Equatable {
  // todo! create your required fields

  final String? productId;

  final String? batchId;

  final String? binLocation;

  @JsonKey(defaultValue: 0)
  final double? currentStock;

  @JsonKey(defaultValue: 0)
  final double? reservedStock;

  @JsonKey(defaultValue: 0)
  final double? availableStock;

  @JsonKey(defaultValue: 0)
  final double? minStockLevel;

  @JsonKey(defaultValue: 0)
  final double? reorderQuantity;

  @JsonKey(defaultValue: 0)
  final double? branchPrice;

  @JsonKey(defaultValue: true)
  final bool? isLowStock;

  @JsonKey(defaultValue: true)
  final bool? isActive;

  final DateTime? lastSoldAt;

  final DateTime? lastRestockedAt;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final ProductSnapshotEntity? product;

  final BatchEntity? batch;

  const InventoryEntity({
    this.productId,
    this.batchId,
    this.binLocation,
    this.currentStock,
    this.reservedStock,
    this.availableStock,
    this.minStockLevel,
    this.reorderQuantity,
    this.branchPrice,
    this.isLowStock,
    this.isActive,
    this.lastSoldAt,
    this.lastRestockedAt,
    this.createdAt,
    this.updatedAt,
    this.product,
    this.batch,
  });

  InventoryEntity copyWith({
    String? productId,
    String? batchId,
    String? binLocation,
    double? currentStock,
    double? reservedStock,
    double? availableStock,
    double? minStockLevel,
    double? reorderQuantity,
    double? branchPrice,
    bool? isLowStock,
    bool? isActive,
    DateTime? lastSoldAt,
    DateTime? lastRestockedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    ProductSnapshotEntity? product,
    BatchEntity? batch,
  }) {
    return InventoryEntity(
      productId: productId ?? this.productId,
      batchId: batchId ?? this.batchId,
      binLocation: binLocation ?? this.binLocation,
      currentStock: currentStock ?? this.currentStock,
      reservedStock: reservedStock ?? this.reservedStock,
      availableStock: availableStock ?? this.availableStock,
      minStockLevel: minStockLevel ?? this.minStockLevel,
      reorderQuantity: reorderQuantity ?? this.reorderQuantity,
      branchPrice: branchPrice ?? this.branchPrice,
      isLowStock: isLowStock ?? this.isLowStock,
      isActive: isActive ?? this.isActive,
      lastSoldAt: lastSoldAt ?? this.lastSoldAt,
      lastRestockedAt: lastRestockedAt ?? this.lastRestockedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      product: product ?? this.product,
      batch: batch ?? this.batch,
    );
  }

  factory InventoryEntity.fromJson(Map<String, dynamic> json) =>
      _$InventoryEntityFromJson(json);

  Map<String, dynamic> toJson() => _$InventoryEntityToJson(this);

  @override
  List<Object?> get props => [
        productId,
        batchId,
        binLocation,
        currentStock,
        reservedStock,
        availableStock,
        minStockLevel,
        reorderQuantity,
        branchPrice,
        isLowStock,
        isActive,
        lastSoldAt,
        lastRestockedAt,
        createdAt,
        updatedAt,
        product,
        batch,
      ];
}
