// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'password_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PasswordEntity _$PasswordEntityFromJson(Map<String, dynamic> json) =>
    PasswordEntity(
      newPassword: json['newPassword'] as String?,
      oldPassword: json['oldPassword'] as String?,
      confirmPassword: json['confirmPassword'] as String?,
      email: json['email'] as String?,
    );

Map<String, dynamic> _$PasswordEntityToJson(PasswordEntity instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('confirmPassword', instance.confirmPassword);
  writeNotNull('newPassword', instance.newPassword);
  writeNotNull('oldPassword', instance.oldPassword);
  writeNotNull('email', instance.email);
  return val;
}
