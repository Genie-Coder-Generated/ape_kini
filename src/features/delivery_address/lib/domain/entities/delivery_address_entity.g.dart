// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_address_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeliveryAddressEntity _$DeliveryAddressEntityFromJson(
  Map<String, dynamic> json,
) =>
    DeliveryAddressEntity(
      id: json['id'] as String?,
      label: json['label'] as String?,
      location: json['location'] == null
          ? null
          : LocationEntity.fromJson(
              json['location'] as Map<String, dynamic>,
            ),
      address: json['address'] == null
          ? null
          : AddressEntity.fromJson(
              json['address'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$DeliveryAddressEntityToJson(
  DeliveryAddressEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('label', instance.label);

  writeNotNull('location', instance.location);

  writeNotNull('address', instance.address);

  return val;
}
