import 'package:activity_log/data/models/activity_log_model.dart';
import 'package:activity_log/domain/entities/activity_log_entity.dart';

extension ActivityLogModelToEntity on ActivityLogModel {
  ActivityLogEntity toEntity() {
    return ActivityLogEntity(
        entityId: entityId,
        id: id,
        action: action,
        entityType: entityType,
        ipAddress: ipAddress,
        createdAt: createdAt,
        admin: admin,
        changes: changes);
  }
}

extension ActivityLogEntityToModel on ActivityLogEntity {
  ActivityLogModel toModel() {
    return ActivityLogModel(
        entityId: entityId,
        id: id,
        action: action,
        entityType: entityType,
        ipAddress: ipAddress,
        createdAt: createdAt,
        admin: admin,
        changes: changes);
  }
}
