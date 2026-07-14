import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';

import '../entities/batch_loss_entity.dart';
import '../repositories/i_repositories/i_batch_loss_repository.dart';
import 'package:batch_loss/applications/data/models/batch_loss_list_query.dart';

class GetAllBatchLosss
    implements IEitherUseCase<List<BatchLossEntity>, BatchLossListQuery> {
  final IBatchLossRepository _iBatchLossRepository;

  GetAllBatchLosss(this._iBatchLossRepository);

  @override
  Future<Either<IFailure, List<BatchLossEntity>>> call(
          BatchLossListQuery params) async =>
      _iBatchLossRepository.getAllBatchLosss(params);
}
