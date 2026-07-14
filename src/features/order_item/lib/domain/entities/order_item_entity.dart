import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:order_item/order_item.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

// Auto generate OrderItem entity from json and to json
part 'order_item_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class OrderItemEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  @JsonKey(defaultValue: 0)
  final double? grandTotal;

  @JsonKey(defaultValue: 0)
  final double? deliveredQuantityGrandTotal;

  @JsonKey(defaultValue: 0)
  final double? orderedQuantity;

  @JsonKey(defaultValue: 0)
  final double? deliveredQuantity;

  @JsonKey(defaultValue: 0)
  final double? totalPrice;

  @JsonKey(defaultValue: 0)
  final double? totalDiscount;

  @JsonKey(defaultValue: 0)
  final double? totalVat;

  final DateTime? addedAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final SellingUnitEntity? selectedUnit;

  const OrderItemEntity({
    this.id,
    this.grandTotal,
    this.deliveredQuantityGrandTotal,
    this.orderedQuantity,
    this.deliveredQuantity,
    this.totalPrice,
    this.totalDiscount,
    this.totalVat,
    this.addedAt,
    this.updatedAt,
    this.selectedUnit,
  });

  OrderItemEntity copyWith({
    String? id,
    double? grandTotal,
    double? deliveredQuantityGrandTotal,
    double? orderedQuantity,
    double? deliveredQuantity,
    double? totalPrice,
    double? totalDiscount,
    double? totalVat,
    DateTime? addedAt,
    DateTime? updatedAt,
    SellingUnitEntity? selectedUnit,
  }) {
    return OrderItemEntity(
      id: id ?? this.id,
      grandTotal: grandTotal ?? this.grandTotal,
      deliveredQuantityGrandTotal:
          deliveredQuantityGrandTotal ?? this.deliveredQuantityGrandTotal,
      orderedQuantity: orderedQuantity ?? this.orderedQuantity,
      deliveredQuantity: deliveredQuantity ?? this.deliveredQuantity,
      totalPrice: totalPrice ?? this.totalPrice,
      totalDiscount: totalDiscount ?? this.totalDiscount,
      totalVat: totalVat ?? this.totalVat,
      addedAt: addedAt ?? this.addedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      selectedUnit: selectedUnit ?? this.selectedUnit,
    );
  }

  factory OrderItemEntity.fromJson(Map<String, dynamic> json) =>
      _$OrderItemEntityFromJson(json);

  Map<String, dynamic> toJson() => _$OrderItemEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        grandTotal,
        deliveredQuantityGrandTotal,
        orderedQuantity,
        deliveredQuantity,
        totalPrice,
        totalDiscount,
        totalVat,
        addedAt,
        updatedAt,
        selectedUnit,
      ];
}
