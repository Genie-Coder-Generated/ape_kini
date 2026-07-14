// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_address_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PublicAddressModel _$PublicAddressModelFromJson(Map<String, dynamic> json) =>
    PublicAddressModel(
      area: json['area'] as String?,
      city: json['city'] as String?,
    );

Map<String, dynamic> _$PublicAddressModelToJson(
  PublicAddressModel instance,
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
