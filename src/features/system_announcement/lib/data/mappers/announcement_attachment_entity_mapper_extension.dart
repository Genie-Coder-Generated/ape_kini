import 'package:system_announcement/data/models/announcement_attachment_model.dart';
import 'package:system_announcement/domain/entities/announcement_attachment_entity.dart';

extension AnnouncementAttachmentModelToEntity on AnnouncementAttachmentModel {
  AnnouncementAttachmentEntity toEntity() {
    return AnnouncementAttachmentEntity(
        fileUrl: fileUrl, fileType: fileType, fileName: fileName);
  }
}

extension AnnouncementAttachmentEntityToModel on AnnouncementAttachmentEntity {
  AnnouncementAttachmentModel toModel() {
    return AnnouncementAttachmentModel(
        fileUrl: fileUrl, fileType: fileType, fileName: fileName);
  }
}
