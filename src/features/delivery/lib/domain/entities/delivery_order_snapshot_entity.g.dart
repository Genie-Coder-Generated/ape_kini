// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_order_snapshot_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeliveryOrderSnapshotEntity _$DeliveryOrderSnapshotEntityFromJson(
  Map<String, dynamic> json,
) =>
    DeliveryOrderSnapshotEntity(
      orderId: json['orderId'] as String?,
      totalItems: json['totalItems'] as int?,
      payableAmount: json['payableAmount'] as double?,
      deliveredAt: json['deliveredAt'] as DateTime?,
      deliveryAddress: json['deliveryAddress'] == null
          ? null
          : DeliveryAddressEntity.fromJson(
              json['deliveryAddress'] as Map<String, dynamic>,
            ),
      orderType: json['orderType'] as OrderType?,
      customerName: json['customerName'] as String?,
      customerPhone: json['customerPhone'] as String?,
      deliveryNote: json['deliveryNote'] as String?,
      proofOfDelivery: json['proofOfDelivery'] as String?,
      customerSignature: json['customerSignature'] as String?,
    );

Map<String, dynamic> _$DeliveryOrderSnapshotEntityToJson(
  DeliveryOrderSnapshotEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('orderId', instance.orderId);

  writeNotNull('totalItems', instance.totalItems);

  writeNotNull('payableAmount', instance.payableAmount);

  writeNotNull('deliveredAt', instance.deliveredAt);

  writeNotNull('deliveryAddress', instance.deliveryAddress);

  writeNotNull('orderType', instance.orderType);

  writeNotNull('customerName', instance.customerName);

  writeNotNull('customerPhone', instance.customerPhone);

  writeNotNull('deliveryNote', instance.deliveryNote);

  writeNotNull('proofOfDelivery', instance.proofOfDelivery);

  writeNotNull('customerSignature', instance.customerSignature);

  return val;
}
