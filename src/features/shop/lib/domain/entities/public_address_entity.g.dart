// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_address_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PublicAddressEntity _$PublicAddressEntityFromJson(
  Map<String, dynamic> json,
) =>
    PublicAddressEntity(
      area: json['area'] as String?,
      city: json['city'] as String?,
    );

Map<String, dynamic> _$PublicAddressEntityToJson(
  PublicAddressEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('area', instance.area);

  writeNotNull('city', instance.city);

  return val;
}
