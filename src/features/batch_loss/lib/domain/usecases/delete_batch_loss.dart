import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:batch_loss/applications/data/models/batch_loss_delete_data.dart';
import 'package:batch_loss/domain/repositories/i_repositories/i_batch_loss_repository.dart';

class DeleteBatchLoss implements IEitherUseCase<bool, BatchLossDeleteData> {
  final IBatchLossRepository _iBatchLossRepository;

  DeleteBatchLoss(this._iBatchLossRepository);

  @override
  Future<Either<IFailure, bool>> call(BatchLossDeleteData params) async =>
      _iBatchLossRepository.deleteBatchLoss(params);
}
