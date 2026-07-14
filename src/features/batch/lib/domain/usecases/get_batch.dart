import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:batch/domain/entities/batch_entity.dart';
import 'package:batch/domain/repositories/i_repositories/i_batch_repository.dart';
import 'package:batch/applications/data/models/batch_query.dart';

class GetBatch implements IEitherUseCase<BatchEntity, BatchQuery> {
  final IBatchRepository _iBatchRepository;

  GetBatch(this._iBatchRepository);

  @override
  Future<Either<IFailure, BatchEntity>> call(BatchQuery params) async =>
      _iBatchRepository.getBatch(params);
}
