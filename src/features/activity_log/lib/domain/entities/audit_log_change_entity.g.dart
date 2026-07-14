// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audit_log_change_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuditLogChangeEntity _$AuditLogChangeEntityFromJson(
  Map<String, dynamic> json,
) =>
    AuditLogChangeEntity(
      fieldName: json['fieldName'] as String?,
      oldValue: json['oldValue'] as String?,
      newValue: json['newValue'] as String?,
    );

Map<String, dynamic> _$AuditLogChangeEntityToJson(
  AuditLogChangeEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('fieldName', instance.fieldName);

  writeNotNull('oldValue', instance.oldValue);

  writeNotNull('newValue', instance.newValue);

  return val;
}
