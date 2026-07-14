// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'set_password_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SetPasswordRequestModel _$SetPasswordRequestModelFromJson(
        Map<String, dynamic> json) =>
    SetPasswordRequestModel(
      userId: json['userId'] as int?,
      companyId: json['companyId'] as int?,
      email: json['email'] as String?,
      fullName: json['fullName'] as String?,
      newPassword: json['newPassword'] as String?,
      confirmPassword: json['confirmPassword'] as String?,
      passwordResetGuid: json['passwordResetGuid'] as String?,
    );

Map<String, dynamic> _$SetPasswordRequestModelToJson(
    SetPasswordRequestModel instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('userId', instance.userId);
  writeNotNull('companyId', instance.companyId);
  writeNotNull('email', instance.email);
  writeNotNull('fullName', instance.fullName);
  writeNotNull('newPassword', instance.newPassword);
  writeNotNull('confirmPassword', instance.confirmPassword);
  writeNotNull('passwordResetGuid', instance.passwordResetGuid);
  return val;
}
