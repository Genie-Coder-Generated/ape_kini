import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:activity_log/activity_log.dart';

// Auto generate ActivityLog entity from json and to json
part 'audit_log_change_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class AuditLogChangeEntity extends Equatable {
  // todo! create your required fields

  final String? fieldName;

  final String? oldValue;

  final String? newValue;

  const AuditLogChangeEntity({
    this.fieldName,
    this.oldValue,
    this.newValue,
  });

  AuditLogChangeEntity copyWith({
    String? fieldName,
    String? oldValue,
    String? newValue,
  }) {
    return AuditLogChangeEntity(
      fieldName: fieldName ?? this.fieldName,
      oldValue: oldValue ?? this.oldValue,
      newValue: newValue ?? this.newValue,
    );
  }

  factory AuditLogChangeEntity.fromJson(Map<String, dynamic> json) =>
      _$AuditLogChangeEntityFromJson(json);

  Map<String, dynamic> toJson() => _$AuditLogChangeEntityToJson(this);

  @override
  List<Object?> get props => [
        fieldName,
        oldValue,
        newValue,
      ];
}
