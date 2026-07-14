// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_item_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CartItemEntity _$CartItemEntityFromJson(
  Map<String, dynamic> json,
) =>
    CartItemEntity(
      id: json['id'] as String?,
      quantity: json['quantity'] as double?,
      totalWeight: json['totalWeight'] as double?,
      subTotal: json['subTotal'] as double?,
      totalDiscount: json['totalDiscount'] as double?,
      totalVat: json['totalVat'] as double?,
      grandTotal: json['grandTotal'] as double?,
      addedAt: json['addedAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      product: json['product'] == null
          ? null
          : ProductSnapshotEntity.fromJson(
              json['product'] as Map<String, dynamic>,
            ),
      selectedUnit: json['selectedUnit'] == null
          ? null
          : SellingUnitEntity.fromJson(
              json['selectedUnit'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$CartItemEntityToJson(
  CartItemEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('quantity', instance.quantity);

  writeNotNull('totalWeight', instance.totalWeight);

  writeNotNull('subTotal', instance.subTotal);

  writeNotNull('totalDiscount', instance.totalDiscount);

  writeNotNull('totalVat', instance.totalVat);

  writeNotNull('grandTotal', instance.grandTotal);

  writeNotNull('addedAt', instance.addedAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('product', instance.product);

  writeNotNull('selectedUnit', instance.selectedUnit);

  return val;
}
