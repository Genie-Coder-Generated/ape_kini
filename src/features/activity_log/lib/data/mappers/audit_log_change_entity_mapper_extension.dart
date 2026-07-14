import 'package:activity_log/data/models/audit_log_change_model.dart';
import 'package:activity_log/domain/entities/audit_log_change_entity.dart';

extension AuditLogChangeModelToEntity on AuditLogChangeModel {
  AuditLogChangeEntity toEntity() {
    return AuditLogChangeEntity(
        fieldName: fieldName, oldValue: oldValue, newValue: newValue);
  }
}

extension AuditLogChangeEntityToModel on AuditLogChangeEntity {
  AuditLogChangeModel toModel() {
    return AuditLogChangeModel(
        fieldName: fieldName, oldValue: oldValue, newValue: newValue);
  }
}
