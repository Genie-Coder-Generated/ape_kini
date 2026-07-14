import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:message/applications/data/models/message_form_data.dart';
import 'package:message/domain/repositories/i_repositories/i_message_repository.dart';

class UpdateMessage implements IEitherUseCase<bool, MessageFormData> {
  final IMessageRepository _iMessageRepository;

  UpdateMessage(this._iMessageRepository);

  @override
  Future<Either<IFailure, bool>> call(MessageFormData params) async =>
      _iMessageRepository.updateMessage(params);
}
