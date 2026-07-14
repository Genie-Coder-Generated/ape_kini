// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContactEntity _$ContactEntityFromJson(
  Map<String, dynamic> json,
) =>
    ContactEntity(
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      websiteUrl: json['websiteUrl'] as String?,
    );

Map<String, dynamic> _$ContactEntityToJson(
  ContactEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('email', instance.email);

  writeNotNull('phone', instance.phone);

  writeNotNull('websiteUrl', instance.websiteUrl);

  return val;
}
