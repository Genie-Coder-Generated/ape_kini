// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_order_item_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PurchaseOrderItemEntity _$PurchaseOrderItemEntityFromJson(
  Map<String, dynamic> json,
) => PurchaseOrderItemEntity(
  productId: json['productId'] as String?,
  productName: json['productName'] as String?,
  quantity: (json['quantity'] as num?)?.toDouble() ?? 0,
  unitPrice: (json['unitPrice'] as num?)?.toDouble() ?? 0,
  totalPrice: (json['totalPrice'] as num?)?.toDouble() ?? 0,
  receivedQuantity: (json['receivedQuantity'] as num?)?.toDouble() ?? 0,
);

Map<String, dynamic> _$PurchaseOrderItemEntityToJson(
  PurchaseOrderItemEntity instance,
) => <String, dynamic>{
  'productId': ?instance.productId,
  'productName': ?instance.productName,
  'quantity': ?instance.quantity,
  'unitPrice': ?instance.unitPrice,
  'totalPrice': ?instance.totalPrice,
  'receivedQuantity': ?instance.receivedQuantity,
};
