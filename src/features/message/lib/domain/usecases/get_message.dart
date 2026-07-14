import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:message/domain/entities/message_entity.dart';
import 'package:message/domain/repositories/i_repositories/i_message_repository.dart';
import 'package:message/applications/data/models/message_query.dart';

class GetMessage implements IEitherUseCase<MessageEntity, MessageQuery> {
  final IMessageRepository _iMessageRepository;

  GetMessage(this._iMessageRepository);

  @override
  Future<Either<IFailure, MessageEntity>> call(MessageQuery params) async =>
      _iMessageRepository.getMessage(params);
}
