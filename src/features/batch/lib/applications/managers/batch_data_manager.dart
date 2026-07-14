import 'package:batch/applications/data/models/batch_delete_data.dart';
import 'package:batch/applications/data/models/batch_form_data.dart';
import 'package:batch/constants/batch_txt_const.dart';
import 'package:batch/domain/usecases/delete_batch.dart';
import 'package:batch/domain/usecases/save_batch.dart';
import 'package:batch/domain/usecases/update_batch.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class BatchDataManager {
  final SaveBatch saveBatch;
  final UpdateBatch updateBatch;
  final DeleteBatch deleteBatch;

  BatchDataManager({
    required this.saveBatch,
    required this.updateBatch,
    required this.deleteBatch,
  });

  Future<String?> saveBatchInfo({
    required BatchFormData batchFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveBatch(
      batchFormData,
    );

    return eitherResponse.handleReport(
      successMsg: BatchTxtConst.batchSavedSuccessfully,
    );
  }

  Future<void> updateBatchInfo({
    required BatchFormData batchFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateBatch(
      batchFormData,
    );

    eitherResponse.handleReport(
      successMsg: BatchTxtConst.batchUpdatedSuccessfully,
    );
  }

  Future<void> deleteBatchInfo({
    required BatchDeleteData batchDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteBatch(
      batchDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: BatchTxtConst.batchDeletedSuccessfully,
    );
  }
}
