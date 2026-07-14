import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:batch_loss/applications/data/models/batch_loss_image_data.dart';

import '../repositories/i_repositories/i_batch_loss_image_repository.dart';

class UploadBatchLossImage extends IEitherUseCase<String, BatchLossImageData> {
  final IBatchLossImageRepository _iBatchLossImageRepository;

  UploadBatchLossImage(this._iBatchLossImageRepository);

  @override
  Future<Either<IFailure, String>> call(BatchLossImageData params) async =>
      _iBatchLossImageRepository.uploadBatchLossImage(params);
}
