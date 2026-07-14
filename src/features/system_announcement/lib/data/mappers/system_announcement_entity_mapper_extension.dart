import 'package:system_announcement/data/models/system_announcement_model.dart';
import 'package:system_announcement/domain/entities/system_announcement_entity.dart';

extension SystemAnnouncementModelToEntity on SystemAnnouncementModel {
  SystemAnnouncementEntity toEntity() {
    return SystemAnnouncementEntity(
        id: id,
        title: title,
        isActive: isActive,
        startAt: startAt,
        endAt: endAt,
        createdAt: createdAt,
        createdBy: createdBy,
        announcementType: announcementType,
        targetAudience: targetAudience,
        message: message);
  }
}

extension SystemAnnouncementEntityToModel on SystemAnnouncementEntity {
  SystemAnnouncementModel toModel() {
    return SystemAnnouncementModel(
        id: id,
        title: title,
        isActive: isActive,
        startAt: startAt,
        endAt: endAt,
        createdAt: createdAt,
        createdBy: createdBy,
        announcementType: announcementType,
        targetAudience: targetAudience,
        message: message);
  }
}
