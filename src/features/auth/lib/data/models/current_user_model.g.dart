// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CurrentUserModel _$CurrentUserModelFromJson(Map<String, dynamic> json) =>
    CurrentUserModel(
      uid: json['uid'] as String?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      url: json['url'] as String?,
      emailVerified: json['emailVerified'] as bool ?? false,
      tokenModel: json['tokenModel'] == null
          ? null
          : TokenModel.fromJson(json['tokenModel'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CurrentUserModelToJson(CurrentUserModel instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('uid', instance.uid);
  writeNotNull('name', instance.name);
  writeNotNull('email', instance.email);
  writeNotNull('emailVerified', instance.emailVerified);
  writeNotNull('url', instance.url);
  writeNotNull('tokenModel', instance.tokenModel?.toJson());
  return val;
}
