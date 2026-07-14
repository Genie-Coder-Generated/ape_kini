import 'package:support_ticket/data/models/ticket_attachment_model.dart';
import 'package:support_ticket/domain/entities/ticket_attachment_entity.dart';

extension TicketAttachmentModelToEntity on TicketAttachmentModel {
  TicketAttachmentEntity toEntity() {
    return TicketAttachmentEntity(
        fileUrl: fileUrl, fileType: fileType, fileName: fileName);
  }
}

extension TicketAttachmentEntityToModel on TicketAttachmentEntity {
  TicketAttachmentModel toModel() {
    return TicketAttachmentModel(
        fileUrl: fileUrl, fileType: fileType, fileName: fileName);
  }
}
