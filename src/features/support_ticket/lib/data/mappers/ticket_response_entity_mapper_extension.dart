import 'package:support_ticket/data/models/ticket_response_model.dart';
import 'package:support_ticket/domain/entities/ticket_response_entity.dart';

extension TicketResponseModelToEntity on TicketResponseModel {
  TicketResponseEntity toEntity() {
    return TicketResponseEntity(
        responseId: responseId,
        isInternal: isInternal,
        createdAt: createdAt,
        responder: responder,
        message: message);
  }
}

extension TicketResponseEntityToModel on TicketResponseEntity {
  TicketResponseModel toModel() {
    return TicketResponseModel(
        responseId: responseId,
        isInternal: isInternal,
        createdAt: createdAt,
        responder: responder,
        message: message);
  }
}
