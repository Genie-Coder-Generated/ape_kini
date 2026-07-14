import 'package:support_ticket/data/models/support_ticket_model.dart';
import 'package:support_ticket/domain/entities/support_ticket_entity.dart';

extension SupportTicketModelToEntity on SupportTicketModel {
  SupportTicketEntity toEntity() {
    return SupportTicketEntity(
        attachments: attachments,
        id: id,
        ticketNumber: ticketNumber,
        subject: subject,
        resolvedAt: resolvedAt,
        createdAt: createdAt,
        assignedTo: assignedTo,
        category: category,
        priority: priority,
        status: status,
        description: description);
  }
}

extension SupportTicketEntityToModel on SupportTicketEntity {
  SupportTicketModel toModel() {
    return SupportTicketModel(
        attachments: attachments,
        id: id,
        ticketNumber: ticketNumber,
        subject: subject,
        resolvedAt: resolvedAt,
        createdAt: createdAt,
        assignedTo: assignedTo,
        category: category,
        priority: priority,
        status: status,
        description: description);
  }
}
