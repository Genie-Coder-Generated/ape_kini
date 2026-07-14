import 'package:json_annotation/json_annotation.dart';
import 'package:activity_log/domain/entities/audit_log_change_entity.dart';
// import 'package:activity_log/activity_log.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate ActivityLog entity from json and to json
part 'audit_log_change_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class AuditLogChangeModel extends AuditLogChangeEntity {
  const AuditLogChangeModel({
    super.fieldName,
    super.oldValue,
    super.newValue,
  });

  factory AuditLogChangeModel.fromJson(Map<String, dynamic> json) =>
      _$AuditLogChangeModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$AuditLogChangeModelToJson(this);
}
