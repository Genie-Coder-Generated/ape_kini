import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:inventory_adjustment/inventory_adjustment.dart';

// Auto generate InventoryAdjustment entity from json and to json
part 'inventory_adjustment_item_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class InventoryAdjustmentItemEntity extends Equatable {
  // todo! create your required fields

  final String? productId;

  final String? variantId;

  final String? batchId;

  final String? productName;

  @JsonKey(defaultValue: 0)
  final double? previousQuantity;

  @JsonKey(defaultValue: 0)
  final double? adjustedQuantity;

  @JsonKey(defaultValue: 0)
  final double? newQuantity;

  @JsonKey(defaultValue: 0)
  final double? unitCost;

  const InventoryAdjustmentItemEntity({
    this.productId,
    this.variantId,
    this.batchId,
    this.productName,
    this.previousQuantity,
    this.adjustedQuantity,
    this.newQuantity,
    this.unitCost,
  });

  InventoryAdjustmentItemEntity copyWith({
    String? productId,
    String? variantId,
    String? batchId,
    String? productName,
    double? previousQuantity,
    double? adjustedQuantity,
    double? newQuantity,
    double? unitCost,
  }) {
    return InventoryAdjustmentItemEntity(
      productId: productId ?? this.productId,
      variantId: variantId ?? this.variantId,
      batchId: batchId ?? this.batchId,
      productName: productName ?? this.productName,
      previousQuantity: previousQuantity ?? this.previousQuantity,
      adjustedQuantity: adjustedQuantity ?? this.adjustedQuantity,
      newQuantity: newQuantity ?? this.newQuantity,
      unitCost: unitCost ?? this.unitCost,
    );
  }

  factory InventoryAdjustmentItemEntity.fromJson(Map<String, dynamic> json) =>
      _$InventoryAdjustmentItemEntityFromJson(json);

  Map<String, dynamic> toJson() => _$InventoryAdjustmentItemEntityToJson(this);

  @override
  List<Object?> get props => [
        productId,
        variantId,
        batchId,
        productName,
        previousQuantity,
        adjustedQuantity,
        newQuantity,
        unitCost,
      ];
}
