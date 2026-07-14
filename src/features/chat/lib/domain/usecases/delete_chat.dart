import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:chat/applications/data/models/chat_delete_data.dart';
import 'package:chat/domain/repositories/i_repositories/i_chat_repository.dart';

class DeleteChat implements IEitherUseCase<bool, ChatDeleteData> {
  final IChatRepository _iChatRepository;

  DeleteChat(this._iChatRepository);

  @override
  Future<Either<IFailure, bool>> call(ChatDeleteData params) async =>
      _iChatRepository.deleteChat(params);
}
