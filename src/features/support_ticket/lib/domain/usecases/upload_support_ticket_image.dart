import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:support_ticket/applications/data/models/support_ticket_image_data.dart';

import '../repositories/i_repositories/i_support_ticket_image_repository.dart';

class UploadSupportTicketImage
    extends IEitherUseCase<String, SupportTicketImageData> {
  final ISupportTicketImageRepository _iSupportTicketImageRepository;

  UploadSupportTicketImage(this._iSupportTicketImageRepository);

  @override
  Future<Either<IFailure, String>> call(SupportTicketImageData params) async =>
      _iSupportTicketImageRepository.uploadSupportTicketImage(params);
}
