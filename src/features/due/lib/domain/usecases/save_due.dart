import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:due/applications/data/models/due_form_data.dart';
import 'package:due/domain/repositories/i_repositories/i_due_repository.dart';

class SaveDue implements IEitherUseCase<String, DueFormData> {
  final IDueRepository _iDueRepository;

  SaveDue(this._iDueRepository);

  @override
  Future<Either<IFailure, String>> call(DueFormData params) async =>
      _iDueRepository.saveDue(params);
}
