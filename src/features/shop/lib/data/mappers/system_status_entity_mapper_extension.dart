import 'package:shop/data/models/system_status_model.dart';
import 'package:shop/domain/entities/system_status_entity.dart';

extension SystemStatusModelToEntity on SystemStatusModel {
  SystemStatusEntity toEntity() {
    return SystemStatusEntity(
        lockedAt: lockedAt, shopStatus: shopStatus, lockReason: lockReason);
  }
}

extension SystemStatusEntityToModel on SystemStatusEntity {
  SystemStatusModel toModel() {
    return SystemStatusModel(
        lockedAt: lockedAt, shopStatus: shopStatus, lockReason: lockReason);
  }
}
