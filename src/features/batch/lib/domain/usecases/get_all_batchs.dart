import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';

import '../entities/batch_entity.dart';
import '../repositories/i_repositories/i_batch_repository.dart';
import 'package:batch/applications/data/models/batch_list_query.dart';

class GetAllBatchs
    implements IEitherUseCase<List<BatchEntity>, BatchListQuery> {
  final IBatchRepository _iBatchRepository;

  GetAllBatchs(this._iBatchRepository);

  @override
  Future<Either<IFailure, List<BatchEntity>>> call(
          BatchListQuery params) async =>
      _iBatchRepository.getAllBatchs(params);
}
