// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cookie_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CookieEntity _$CookieEntityFromJson(Map<String, dynamic> json) => CookieEntity(
      id: json['id'] as String?,
    );

Map<String, dynamic> _$CookieEntityToJson(CookieEntity instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);
  return val;
}
