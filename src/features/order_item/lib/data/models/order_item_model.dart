import 'package:json_annotation/json_annotation.dart';
import 'package:order_item/domain/entities/order_item_entity.dart';
// import 'package:order_item/order_item.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate OrderItem entity from json and to json
part 'order_item_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class OrderItemModel extends OrderItemEntity {
  const OrderItemModel({
    super.id,
    super.grandTotal,
    super.deliveredQuantityGrandTotal,
    super.orderedQuantity,
    super.deliveredQuantity,
    super.totalPrice,
    super.totalDiscount,
    super.totalVat,
    super.addedAt,
    super.updatedAt,
    super.selectedUnit,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) =>
      _$OrderItemModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$OrderItemModelToJson(this);
}
