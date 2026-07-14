import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:message/applications/data/models/message_delete_data.dart';
import 'package:message/domain/repositories/i_repositories/i_message_repository.dart';

class DeleteMessage implements IEitherUseCase<bool, MessageDeleteData> {
  final IMessageRepository _iMessageRepository;

  DeleteMessage(this._iMessageRepository);

  @override
  Future<Either<IFailure, bool>> call(MessageDeleteData params) async =>
      _iMessageRepository.deleteMessage(params);
}
