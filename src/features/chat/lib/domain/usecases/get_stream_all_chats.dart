import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:chat/domain/entities/chat_entity.dart';
import 'package:chat/domain/repositories/i_repositories/i_chat_repository.dart';
import 'package:chat/applications/data/models/chat_list_query.dart';

class GetStreamAllChats
    implements IOptionStreamUseCase<List<ChatEntity>, ChatListQuery> {
  final IChatRepository _iChatRepository;

  GetStreamAllChats(this._iChatRepository);

  @override
  Option<Stream<List<ChatEntity>>> call(ChatListQuery params) =>
      _iChatRepository.getStreamAllChats(params);
}
