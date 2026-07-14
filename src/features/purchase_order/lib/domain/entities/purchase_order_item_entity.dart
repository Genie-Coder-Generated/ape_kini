import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:purchase_order/purchase_order.dart';

// Auto generate PurchaseOrder entity from json and to json
part 'purchase_order_item_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class PurchaseOrderItemEntity extends Equatable {
  // todo! create your required fields

  final String? productId;

  final String? productName;

  @JsonKey(defaultValue: 0)
  final double? quantity;

  @JsonKey(defaultValue: 0)
  final double? unitPrice;

  @JsonKey(defaultValue: 0)
  final double? totalPrice;

  @JsonKey(defaultValue: 0)
  final double? receivedQuantity;

  const PurchaseOrderItemEntity({
    this.productId,
    this.productName,
    this.quantity,
    this.unitPrice,
    this.totalPrice,
    this.receivedQuantity,
  });

  PurchaseOrderItemEntity copyWith({
    String? productId,
    String? productName,
    double? quantity,
    double? unitPrice,
    double? totalPrice,
    double? receivedQuantity,
  }) {
    return PurchaseOrderItemEntity(
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
      totalPrice: totalPrice ?? this.totalPrice,
      receivedQuantity: receivedQuantity ?? this.receivedQuantity,
    );
  }

  factory PurchaseOrderItemEntity.fromJson(Map<String, dynamic> json) =>
      _$PurchaseOrderItemEntityFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseOrderItemEntityToJson(this);

  @override
  List<Object?> get props => [
        productId,
        productName,
        quantity,
        unitPrice,
        totalPrice,
        receivedQuantity,
      ];
}
