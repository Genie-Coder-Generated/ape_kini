// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_item_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeliveryItemEntity _$DeliveryItemEntityFromJson(
  Map<String, dynamic> json,
) =>
    DeliveryItemEntity(
      orderId: json['orderId'] as String?,
      orderItemId: json['orderItemId'] as String?,
      id: json['id'] as String?,
      deliveredQty: json['deliveredQty'] as double?,
      isReturn: json['isReturn'] as bool?,
      product: json['product'] == null
          ? null
          : ProfileEntity.fromJson(
              json['product'] as Map<String, dynamic>,
            ),
      selectedUnit: json['selectedUnit'] == null
          ? null
          : SellingUnitEntity.fromJson(
              json['selectedUnit'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$DeliveryItemEntityToJson(
  DeliveryItemEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('orderId', instance.orderId);

  writeNotNull('orderItemId', instance.orderItemId);

  writeNotNull('id', instance.id);

  writeNotNull('deliveredQty', instance.deliveredQty);

  writeNotNull('isReturn', instance.isReturn);

  writeNotNull('product', instance.product);

  writeNotNull('selectedUnit', instance.selectedUnit);

  return val;
}
