import 'package:support_ticket/data/models/support_ticket_model.dart';
import 'package:support_ticket/domain/entities/support_ticket_entity.dart';

abstract class ISupportTicketServiceFireStoreDataSource {
  Future<String?> saveSupportTicket({
    required SupportTicketModel supportTicket,
    required String userId,
  });

  Future<bool> updateSupportTicket({
    required SupportTicketModel supportTicket,
    required String userId,
  });

  Future<bool> deleteSupportTicket({
    required String supportTicketId,
    required String userId,
  });

  Future<SupportTicketEntity?> getSupportTicket({
    required String supportTicketId,
    required String userId,
  });

  Stream<List<SupportTicketEntity>>? getStreamAllSupportTickets({
    required String userId,
  });
}
