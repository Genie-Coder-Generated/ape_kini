import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:support_ticket/applications/data/models/support_ticket_form_data.dart';
import 'package:support_ticket/applications/data/models/support_ticket_delete_data.dart';
import 'package:support_ticket/applications/data/models/support_ticket_list_query.dart';
import 'package:support_ticket/applications/data/models/support_ticket_query.dart';

import '../../entities/support_ticket_entity.dart';

abstract class ISupportTicketRepository {
  Future<Either<IFailure, String>> saveSupportTicket(
      SupportTicketFormData supportTicketFormData);
  Future<Either<IFailure, bool>> updateSupportTicket(
      SupportTicketFormData supportTicketFormData);
  Future<Either<IFailure, bool>> deleteSupportTicket(
      SupportTicketDeleteData supportTicketDeleteData);
  Future<Either<IFailure, SupportTicketEntity>> getSupportTicket(
      SupportTicketQuery supportTicketQuery);

  Option<Stream<List<SupportTicketEntity>>> getStreamAllSupportTickets(
      SupportTicketListQuery supportTicketListQuery);
}
