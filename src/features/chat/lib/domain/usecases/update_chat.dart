import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:chat/applications/data/models/chat_form_data.dart';
import 'package:chat/domain/repositories/i_repositories/i_chat_repository.dart';

class UpdateChat implements IEitherUseCase<bool, ChatFormData> {
  final IChatRepository _iChatRepository;

  UpdateChat(this._iChatRepository);

  @override
  Future<Either<IFailure, bool>> call(ChatFormData params) async =>
      _iChatRepository.updateChat(params);
}
