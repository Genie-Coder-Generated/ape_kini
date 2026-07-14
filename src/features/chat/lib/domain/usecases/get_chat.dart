import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:chat/domain/entities/chat_entity.dart';
import 'package:chat/domain/repositories/i_repositories/i_chat_repository.dart';
import 'package:chat/applications/data/models/chat_query.dart';

class GetChat implements IEitherUseCase<ChatEntity, ChatQuery> {
  final IChatRepository _iChatRepository;

  GetChat(this._iChatRepository);

  @override
  Future<Either<IFailure, ChatEntity>> call(ChatQuery params) async =>
      _iChatRepository.getChat(params);
}
