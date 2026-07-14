// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forgot_password_request_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ForgotPasswordRequestEntity _$ForgotPasswordRequestEntityFromJson(
        Map<String, dynamic> json) =>
    ForgotPasswordRequestEntity(
      email: json['email'] as String?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$ForgotPasswordRequestEntityToJson(
    ForgotPasswordRequestEntity instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('email', instance.email);
  writeNotNull('message', instance.message);
  return val;
}
