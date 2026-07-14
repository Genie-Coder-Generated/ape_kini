import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:message/applications/data/models/message_form_data.dart';
import 'package:message/domain/repositories/i_repositories/i_message_repository.dart';

class SaveMessage implements IEitherUseCase<String, MessageFormData> {
  final IMessageRepository _iMessageRepository;

  SaveMessage(this._iMessageRepository);

  @override
  Future<Either<IFailure, String>> call(MessageFormData params) async =>
      _iMessageRepository.saveMessage(params);
}
