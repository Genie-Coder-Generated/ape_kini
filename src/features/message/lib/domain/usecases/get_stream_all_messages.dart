import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:message/domain/entities/message_entity.dart';
import 'package:message/domain/repositories/i_repositories/i_message_repository.dart';
import 'package:message/applications/data/models/message_list_query.dart';

class GetStreamAllMessages
    implements IOptionStreamUseCase<List<MessageEntity>, MessageListQuery> {
  final IMessageRepository _iMessageRepository;

  GetStreamAllMessages(this._iMessageRepository);

  @override
  Option<Stream<List<MessageEntity>>> call(MessageListQuery params) =>
      _iMessageRepository.getStreamAllMessages(params);
}
