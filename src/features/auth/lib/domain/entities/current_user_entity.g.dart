// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_user_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CurrentUserEntity _$CurrentUserEntityFromJson(Map<String, dynamic> json) =>
    CurrentUserEntity(
      uid: json['uid'] as String?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      mobile: json['mobile'] as String?,
      avatarUrl: json['url'] as String?,
      emailVerified: json['emailVerified'] as bool ?? false,
      tokenModel: json['tokenModel'] == null
          ? null
          : TokenEntity.fromJson(json['tokenModel'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CurrentUserEntityToJson(CurrentUserEntity instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('uid', instance.uid);
  writeNotNull('name', instance.name);
  writeNotNull('email', instance.email);
  writeNotNull('mobile', instance.mobile);
  writeNotNull('url', instance.avatarUrl);
  writeNotNull('emailVerified', instance.emailVerified);
  writeNotNull('tokenModel', instance.tokenModel?.toJson());
  return val;
}
