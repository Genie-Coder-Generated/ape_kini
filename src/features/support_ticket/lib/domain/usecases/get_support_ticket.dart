import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:support_ticket/domain/entities/support_ticket_entity.dart';
import 'package:support_ticket/domain/repositories/i_repositories/i_support_ticket_repository.dart';
import 'package:support_ticket/applications/data/models/support_ticket_query.dart';

class GetSupportTicket
    implements IEitherUseCase<SupportTicketEntity, SupportTicketQuery> {
  final ISupportTicketRepository _iSupportTicketRepository;

  GetSupportTicket(this._iSupportTicketRepository);

  @override
  Future<Either<IFailure, SupportTicketEntity>> call(
          SupportTicketQuery params) async =>
      _iSupportTicketRepository.getSupportTicket(params);
}
