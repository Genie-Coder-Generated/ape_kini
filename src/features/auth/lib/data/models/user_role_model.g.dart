// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_role_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserRoleModel _$UserRoleModelFromJson(Map<String, dynamic> json) =>
    UserRoleModel(
      companyId: json['cId'] as int?,
      uId: json['uId'] as int?,
      roles: (json['roles'] as List<dynamic>?)?.map((e) => e as int).toList(),
    );

Map<String, dynamic> _$UserRoleModelToJson(UserRoleModel instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('cId', instance.companyId);
  writeNotNull('uId', instance.uId);
  writeNotNull('roles', instance.roles);
  return val;
}
