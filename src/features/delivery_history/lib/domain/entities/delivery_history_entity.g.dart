// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_history_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeliveryHistoryEntity _$DeliveryHistoryEntityFromJson(
  Map<String, dynamic> json,
) =>
    DeliveryHistoryEntity(
      orderId: json['orderId'] as String?,
      id: json['id'] as String?,
      deliveryFee: json['deliveryFee'] as double?,
      tipAmount: json['tipAmount'] as double?,
      distanceKm: json['distanceKm'] as double?,
      pickedUpAt: json['pickedUpAt'] as DateTime?,
      deliveredAt: json['deliveredAt'] as DateTime?,
      createdAt: json['createdAt'] as DateTime?,
      customer: json['customer'] == null
          ? null
          : ProfileEntity.fromJson(
              json['customer'] as Map<String, dynamic>,
            ),
      shop: json['shop'] == null
          ? null
          : ProfileEntity.fromJson(
              json['shop'] as Map<String, dynamic>,
            ),
      deliveryOutcome: json['deliveryOutcome'] as DeliveryOutcome?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$DeliveryHistoryEntityToJson(
  DeliveryHistoryEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('orderId', instance.orderId);

  writeNotNull('id', instance.id);

  writeNotNull('deliveryFee', instance.deliveryFee);

  writeNotNull('tipAmount', instance.tipAmount);

  writeNotNull('distanceKm', instance.distanceKm);

  writeNotNull('pickedUpAt', instance.pickedUpAt);

  writeNotNull('deliveredAt', instance.deliveredAt);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('customer', instance.customer);

  writeNotNull('shop', instance.shop);

  writeNotNull('deliveryOutcome', instance.deliveryOutcome);

  writeNotNull('notes', instance.notes);

  return val;
}
