import 'package:json_annotation/json_annotation.dart';
import 'package:purchase_order/domain/entities/purchase_order_item_entity.dart';
// import 'package:purchase_order/purchase_order.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate PurchaseOrder entity from json and to json
part 'purchase_order_item_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class PurchaseOrderItemModel extends PurchaseOrderItemEntity {
  const PurchaseOrderItemModel({
    super.productId,
    super.productName,
    super.quantity,
    super.unitPrice,
    super.totalPrice,
    super.receivedQuantity,
  });

  factory PurchaseOrderItemModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseOrderItemModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$PurchaseOrderItemModelToJson(this);
}
