import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:cart_item/cart_item.dart';

import 'package:product/domain/entities/product_snapshot_entity.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

// Auto generate CartItem entity from json and to json
part 'cart_item_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class CartItemEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  @JsonKey(defaultValue: 0)
  final double? quantity;

  @JsonKey(defaultValue: 0)
  final double? totalWeight;

  @JsonKey(defaultValue: 0)
  final double? subTotal;

  @JsonKey(defaultValue: 0)
  final double? totalDiscount;

  @JsonKey(defaultValue: 0)
  final double? totalVat;

  @JsonKey(defaultValue: 0)
  final double? grandTotal;

  final DateTime? addedAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final ProductSnapshotEntity? product;

  final SellingUnitEntity? selectedUnit;

  const CartItemEntity({
    this.id,
    this.quantity,
    this.totalWeight,
    this.subTotal,
    this.totalDiscount,
    this.totalVat,
    this.grandTotal,
    this.addedAt,
    this.updatedAt,
    this.product,
    this.selectedUnit,
  });

  CartItemEntity copyWith({
    String? id,
    double? quantity,
    double? totalWeight,
    double? subTotal,
    double? totalDiscount,
    double? totalVat,
    double? grandTotal,
    DateTime? addedAt,
    DateTime? updatedAt,
    ProductSnapshotEntity? product,
    SellingUnitEntity? selectedUnit,
  }) {
    return CartItemEntity(
      id: id ?? this.id,
      quantity: quantity ?? this.quantity,
      totalWeight: totalWeight ?? this.totalWeight,
      subTotal: subTotal ?? this.subTotal,
      totalDiscount: totalDiscount ?? this.totalDiscount,
      totalVat: totalVat ?? this.totalVat,
      grandTotal: grandTotal ?? this.grandTotal,
      addedAt: addedAt ?? this.addedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      product: product ?? this.product,
      selectedUnit: selectedUnit ?? this.selectedUnit,
    );
  }

  factory CartItemEntity.fromJson(Map<String, dynamic> json) =>
      _$CartItemEntityFromJson(json);

  Map<String, dynamic> toJson() => _$CartItemEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        quantity,
        totalWeight,
        subTotal,
        totalDiscount,
        totalVat,
        grandTotal,
        addedAt,
        updatedAt,
        product,
        selectedUnit,
      ];
}
