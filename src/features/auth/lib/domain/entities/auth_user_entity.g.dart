// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_user_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthUserEntity _$AuthUserEntityFromJson(Map<String, dynamic> json) =>
    AuthUserEntity(
      uid: json['uid'] as String?,
      name: json['name'] as String?,
      token: json['token'] == null
          ? null
          : TokenEntity.fromJson(json['token'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AuthUserEntityToJson(AuthUserEntity instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('uid', instance.uid);
  writeNotNull('name', instance.name);
  writeNotNull('token', instance.token?.toJson());
  return val;
}
