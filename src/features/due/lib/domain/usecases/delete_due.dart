import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:due/applications/data/models/due_delete_data.dart';
import 'package:due/domain/repositories/i_repositories/i_due_repository.dart';

class DeleteDue implements IEitherUseCase<bool, DueDeleteData> {
  final IDueRepository _iDueRepository;

  DeleteDue(this._iDueRepository);

  @override
  Future<Either<IFailure, bool>> call(DueDeleteData params) async =>
      _iDueRepository.deleteDue(params);
}
