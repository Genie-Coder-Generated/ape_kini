// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'password_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PasswordModel _$PasswordModelFromJson(Map<String, dynamic> json) =>
    PasswordModel(
      newPassword: json['newPassword'] as String?,
      oldPassword: json['oldPassword'] as String?,
      confirmPassword: json['confirmPassword'] as String?,
    );

Map<String, dynamic> _$PasswordModelToJson(PasswordModel instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('confirmPassword', instance.confirmPassword);
  writeNotNull('newPassword', instance.newPassword);
  writeNotNull('oldPassword', instance.oldPassword);
  return val;
}
