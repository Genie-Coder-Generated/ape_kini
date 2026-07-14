// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forgot_password_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ForgotPasswordRequestModel _$ForgotPasswordRequestModelFromJson(
        Map<String, dynamic> json) =>
    ForgotPasswordRequestModel(
      email: json['email'] as String?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$ForgotPasswordRequestModelToJson(
    ForgotPasswordRequestModel instance) {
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
