import 'package:json_annotation/json_annotation.dart';
import 'package:cart_item/domain/entities/cart_item_entity.dart';
// import 'package:cart_item/cart_item.dart';

import 'package:product/domain/entities/product_snapshot_entity.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate CartItem entity from json and to json
part 'cart_item_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class CartItemModel extends CartItemEntity {
  const CartItemModel({
    super.id,
    super.quantity,
    super.totalWeight,
    super.subTotal,
    super.totalDiscount,
    super.totalVat,
    super.grandTotal,
    super.addedAt,
    super.updatedAt,
    super.product,
    super.selectedUnit,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) =>
      _$CartItemModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$CartItemModelToJson(this);
}
