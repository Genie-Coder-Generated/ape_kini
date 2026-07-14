import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:batch_loss/domain/repositories/i_repositories/i_batch_loss_image_repository.dart';

class DeleteBatchLossImage extends IEitherUseCase<bool, String> {
  final IBatchLossImageRepository _iBatchLossImageRepository;

  DeleteBatchLossImage(this._iBatchLossImageRepository);

  @override
  Future<Either<IFailure, bool>> call(String params) async =>
      _iBatchLossImageRepository.deleteBatchLossImage(params);
}
