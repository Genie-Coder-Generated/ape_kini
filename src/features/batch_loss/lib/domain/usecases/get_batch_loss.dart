import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:batch_loss/domain/entities/batch_loss_entity.dart';
import 'package:batch_loss/domain/repositories/i_repositories/i_batch_loss_repository.dart';
import 'package:batch_loss/applications/data/models/batch_loss_query.dart';

class GetBatchLoss implements IEitherUseCase<BatchLossEntity, BatchLossQuery> {
  final IBatchLossRepository _iBatchLossRepository;

  GetBatchLoss(this._iBatchLossRepository);

  @override
  Future<Either<IFailure, BatchLossEntity>> call(BatchLossQuery params) async =>
      _iBatchLossRepository.getBatchLoss(params);
}
