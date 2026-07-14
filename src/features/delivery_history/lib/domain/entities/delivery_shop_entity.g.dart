// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_shop_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeliveryShopEntity _$DeliveryShopEntityFromJson(
  Map<String, dynamic> json,
) =>
    DeliveryShopEntity(
      shopId: json['shopId'] as String?,
      name: json['name'] as String?,
      phone: json['phone'] as String?,
      location: json['location'] == null
          ? null
          : LocationEntity.fromJson(
              json['location'] as Map<String, dynamic>,
            ),
      address: json['address'] as String?,
    );

Map<String, dynamic> _$DeliveryShopEntityToJson(
  DeliveryShopEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('shopId', instance.shopId);

  writeNotNull('name', instance.name);

  writeNotNull('phone', instance.phone);

  writeNotNull('location', instance.location);

  writeNotNull('address', instance.address);

  return val;
}
