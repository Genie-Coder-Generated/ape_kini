import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:batch/applications/data/models/batch_form_data.dart';
import 'package:batch/domain/repositories/i_repositories/i_batch_repository.dart';

class UpdateBatch implements IEitherUseCase<bool, BatchFormData> {
  final IBatchRepository _iBatchRepository;

  UpdateBatch(this._iBatchRepository);

  @override
  Future<Either<IFailure, bool>> call(BatchFormData params) async =>
      _iBatchRepository.updateBatch(params);
}
