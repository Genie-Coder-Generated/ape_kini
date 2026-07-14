import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:batch/applications/data/models/batch_form_data.dart';
import 'package:batch/domain/repositories/i_repositories/i_batch_repository.dart';

class SaveBatch implements IEitherUseCase<String, BatchFormData> {
  final IBatchRepository _iBatchRepository;

  SaveBatch(this._iBatchRepository);

  @override
  Future<Either<IFailure, String>> call(BatchFormData params) async =>
      _iBatchRepository.saveBatch(params);
}
