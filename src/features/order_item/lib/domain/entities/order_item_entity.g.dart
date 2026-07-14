// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_item_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderItemEntity _$OrderItemEntityFromJson(
  Map<String, dynamic> json,
) =>
    OrderItemEntity(
      id: json['id'] as String?,
      grandTotal: json['grandTotal'] as double?,
      deliveredQuantityGrandTotal:
          json['deliveredQuantityGrandTotal'] as double?,
      orderedQuantity: json['orderedQuantity'] as double?,
      deliveredQuantity: json['deliveredQuantity'] as double?,
      totalPrice: json['totalPrice'] as double?,
      totalDiscount: json['totalDiscount'] as double?,
      totalVat: json['totalVat'] as double?,
      addedAt: json['addedAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      selectedUnit: json['selectedUnit'] == null
          ? null
          : SellingUnitEntity.fromJson(
              json['selectedUnit'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$OrderItemEntityToJson(
  OrderItemEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('grandTotal', instance.grandTotal);

  writeNotNull(
      'deliveredQuantityGrandTotal', instance.deliveredQuantityGrandTotal);

  writeNotNull('orderedQuantity', instance.orderedQuantity);

  writeNotNull('deliveredQuantity', instance.deliveredQuantity);

  writeNotNull('totalPrice', instance.totalPrice);

  writeNotNull('totalDiscount', instance.totalDiscount);

  writeNotNull('totalVat', instance.totalVat);

  writeNotNull('addedAt', instance.addedAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('selectedUnit', instance.selectedUnit);

  return val;
}
