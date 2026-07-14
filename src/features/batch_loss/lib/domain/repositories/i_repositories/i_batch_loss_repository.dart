import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:batch_loss/applications/data/models/batch_loss_form_data.dart';
import 'package:batch_loss/applications/data/models/batch_loss_delete_data.dart';
import 'package:batch_loss/applications/data/models/batch_loss_list_query.dart';
import 'package:batch_loss/applications/data/models/batch_loss_query.dart';

import '../../entities/batch_loss_entity.dart';

abstract class IBatchLossRepository {
  Future<Either<IFailure, String>> saveBatchLoss(
      BatchLossFormData batchLossFormData);
  Future<Either<IFailure, bool>> updateBatchLoss(
      BatchLossFormData batchLossFormData);
  Future<Either<IFailure, bool>> deleteBatchLoss(
      BatchLossDeleteData batchLossDeleteData);
  Future<Either<IFailure, BatchLossEntity>> getBatchLoss(
      BatchLossQuery batchLossQuery);

  Future<Either<IFailure, List<BatchLossEntity>>> getAllBatchLosss(
      BatchLossListQuery batchLossListQuery);
}
