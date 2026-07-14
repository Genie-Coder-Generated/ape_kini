// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_visibility_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContactVisibilityEntity _$ContactVisibilityEntityFromJson(
  Map<String, dynamic> json,
) =>
    ContactVisibilityEntity(
      showPhone: json['showPhone'] as bool?,
      showEmail: json['showEmail'] as bool?,
    );

Map<String, dynamic> _$ContactVisibilityEntityToJson(
  ContactVisibilityEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('showPhone', instance.showPhone);

  writeNotNull('showEmail', instance.showEmail);

  return val;
}
