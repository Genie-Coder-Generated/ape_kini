import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:support_ticket/applications/data/models/support_ticket_form_data.dart';
import 'package:support_ticket/domain/repositories/i_repositories/i_support_ticket_repository.dart';

class UpdateSupportTicket
    implements IEitherUseCase<bool, SupportTicketFormData> {
  final ISupportTicketRepository _iSupportTicketRepository;

  UpdateSupportTicket(this._iSupportTicketRepository);

  @override
  Future<Either<IFailure, bool>> call(SupportTicketFormData params) async =>
      _iSupportTicketRepository.updateSupportTicket(params);
}
