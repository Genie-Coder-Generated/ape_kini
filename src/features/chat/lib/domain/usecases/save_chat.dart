import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:chat/applications/data/models/chat_form_data.dart';
import 'package:chat/domain/repositories/i_repositories/i_chat_repository.dart';

class SaveChat implements IEitherUseCase<String, ChatFormData> {
  final IChatRepository _iChatRepository;

  SaveChat(this._iChatRepository);

  @override
  Future<Either<IFailure, String>> call(ChatFormData params) async =>
      _iChatRepository.saveChat(params);
}
