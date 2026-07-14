import 'package:issue/data/models/issue_attachment_model.dart';
import 'package:issue/domain/entities/issue_attachment_entity.dart';

extension IssueAttachmentModelToEntity on IssueAttachmentModel {
  IssueAttachmentEntity toEntity() {
    return IssueAttachmentEntity(
        fileUrl: fileUrl, fileType: fileType, uploadedAt: uploadedAt);
  }
}

extension IssueAttachmentEntityToModel on IssueAttachmentEntity {
  IssueAttachmentModel toModel() {
    return IssueAttachmentModel(
        fileUrl: fileUrl, fileType: fileType, uploadedAt: uploadedAt);
  }
}
