import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:batch/applications/data/models/batch_delete_data.dart';
import 'package:batch/domain/repositories/i_repositories/i_batch_repository.dart';

class DeleteBatch implements IEitherUseCase<bool, BatchDeleteData> {
  final IBatchRepository _iBatchRepository;

  DeleteBatch(this._iBatchRepository);

  @override
  Future<Either<IFailure, bool>> call(BatchDeleteData params) async =>
      _iBatchRepository.deleteBatch(params);
}
