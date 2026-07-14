// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_visibility_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContactVisibilityModel _$ContactVisibilityModelFromJson(
        Map<String, dynamic> json) =>
    ContactVisibilityModel(
      showPhone: json['showPhone'] as bool?,
      showEmail: json['showEmail'] as bool?,
    );

Map<String, dynamic> _$ContactVisibilityModelToJson(
  ContactVisibilityModel instance,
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
