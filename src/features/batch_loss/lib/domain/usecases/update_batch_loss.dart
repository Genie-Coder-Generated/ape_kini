import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:batch_loss/applications/data/models/batch_loss_form_data.dart';
import 'package:batch_loss/domain/repositories/i_repositories/i_batch_loss_repository.dart';

class UpdateBatchLoss implements IEitherUseCase<bool, BatchLossFormData> {
  final IBatchLossRepository _iBatchLossRepository;

  UpdateBatchLoss(this._iBatchLossRepository);

  @override
  Future<Either<IFailure, bool>> call(BatchLossFormData params) async =>
      _iBatchLossRepository.updateBatchLoss(params);
}
