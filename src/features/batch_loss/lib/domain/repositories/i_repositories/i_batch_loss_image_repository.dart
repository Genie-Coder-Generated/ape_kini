import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:batch_loss/applications/data/models/batch_loss_image_data.dart';

abstract class IBatchLossImageRepository {
  Future<Either<IFailure, String>> uploadBatchLossImage(
      BatchLossImageData batchLossImageData);
  Future<Either<IFailure, bool>> deleteBatchLossImage(String imgUrl);
}
