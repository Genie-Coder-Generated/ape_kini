import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:support_ticket/domain/repositories/i_repositories/i_support_ticket_image_repository.dart';

class DeleteSupportTicketImage extends IEitherUseCase<bool, String> {
  final ISupportTicketImageRepository _iSupportTicketImageRepository;

  DeleteSupportTicketImage(this._iSupportTicketImageRepository);

  @override
  Future<Either<IFailure, bool>> call(String params) async =>
      _iSupportTicketImageRepository.deleteSupportTicketImage(params);
}
