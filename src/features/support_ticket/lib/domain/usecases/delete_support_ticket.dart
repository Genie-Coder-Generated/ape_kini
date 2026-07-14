import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:support_ticket/applications/data/models/support_ticket_delete_data.dart';
import 'package:support_ticket/domain/repositories/i_repositories/i_support_ticket_repository.dart';

class DeleteSupportTicket
    implements IEitherUseCase<bool, SupportTicketDeleteData> {
  final ISupportTicketRepository _iSupportTicketRepository;

  DeleteSupportTicket(this._iSupportTicketRepository);

  @override
  Future<Either<IFailure, bool>> call(SupportTicketDeleteData params) async =>
      _iSupportTicketRepository.deleteSupportTicket(params);
}
