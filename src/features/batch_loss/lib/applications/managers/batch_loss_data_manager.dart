import 'package:batch_loss/applications/data/models/batch_loss_delete_data.dart';
import 'package:batch_loss/applications/data/models/batch_loss_form_data.dart';
import 'package:batch_loss/constants/batch_loss_txt_const.dart';
import 'package:batch_loss/domain/usecases/delete_batch_loss.dart';
import 'package:batch_loss/domain/usecases/save_batch_loss.dart';
import 'package:batch_loss/domain/usecases/update_batch_loss.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class BatchLossDataManager {
  final SaveBatchLoss saveBatchLoss;
  final UpdateBatchLoss updateBatchLoss;
  final DeleteBatchLoss deleteBatchLoss;

  BatchLossDataManager({
    required this.saveBatchLoss,
    required this.updateBatchLoss,
    required this.deleteBatchLoss,
  });

  Future<String?> saveBatchLossInfo({
    required BatchLossFormData batchLossFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveBatchLoss(
      batchLossFormData,
    );

    return eitherResponse.handleReport(
      successMsg: BatchLossTxtConst.batchLossSavedSuccessfully,
    );
  }

  Future<void> updateBatchLossInfo({
    required BatchLossFormData batchLossFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateBatchLoss(
      batchLossFormData,
    );

    eitherResponse.handleReport(
      successMsg: BatchLossTxtConst.batchLossUpdatedSuccessfully,
    );
  }

  Future<void> deleteBatchLossInfo({
    required BatchLossDeleteData batchLossDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteBatchLoss(
      batchLossDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: BatchLossTxtConst.batchLossDeletedSuccessfully,
    );
  }
}
