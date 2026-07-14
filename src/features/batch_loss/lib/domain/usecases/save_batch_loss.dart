import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:batch_loss/applications/data/models/batch_loss_form_data.dart';
import 'package:batch_loss/domain/repositories/i_repositories/i_batch_loss_repository.dart';

class SaveBatchLoss implements IEitherUseCase<String, BatchLossFormData> {
  final IBatchLossRepository _iBatchLossRepository;

  SaveBatchLoss(this._iBatchLossRepository);

  @override
  Future<Either<IFailure, String>> call(BatchLossFormData params) async =>
      _iBatchLossRepository.saveBatchLoss(params);
}
