import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:support_ticket/domain/entities/support_ticket_entity.dart';
import 'package:support_ticket/domain/repositories/i_repositories/i_support_ticket_repository.dart';
import 'package:support_ticket/applications/data/models/support_ticket_list_query.dart';

class GetStreamAllSupportTickets
    implements
        IOptionStreamUseCase<List<SupportTicketEntity>,
            SupportTicketListQuery> {
  final ISupportTicketRepository _iSupportTicketRepository;

  GetStreamAllSupportTickets(this._iSupportTicketRepository);

  @override
  Option<Stream<List<SupportTicketEntity>>> call(
          SupportTicketListQuery params) =>
      _iSupportTicketRepository.getStreamAllSupportTickets(params);
}
