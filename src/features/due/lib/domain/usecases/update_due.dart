import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:due/applications/data/models/due_form_data.dart';
import 'package:due/domain/repositories/i_repositories/i_due_repository.dart';

class UpdateDue implements IEitherUseCase<bool, DueFormData> {
  final IDueRepository _iDueRepository;

  UpdateDue(this._iDueRepository);

  @override
  Future<Either<IFailure, bool>> call(DueFormData params) async =>
      _iDueRepository.updateDue(params);
}
