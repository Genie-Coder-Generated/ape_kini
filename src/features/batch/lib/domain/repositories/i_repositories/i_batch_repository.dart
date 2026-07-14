import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:batch/applications/data/models/batch_form_data.dart';
import 'package:batch/applications/data/models/batch_delete_data.dart';
import 'package:batch/applications/data/models/batch_list_query.dart';
import 'package:batch/applications/data/models/batch_query.dart';

import '../../entities/batch_entity.dart';

abstract class IBatchRepository {
  Future<Either<IFailure, String>> saveBatch(BatchFormData batchFormData);
  Future<Either<IFailure, bool>> updateBatch(BatchFormData batchFormData);
  Future<Either<IFailure, bool>> deleteBatch(BatchDeleteData batchDeleteData);
  Future<Either<IFailure, BatchEntity>> getBatch(BatchQuery batchQuery);

  Future<Either<IFailure, List<BatchEntity>>> getAllBatchs(
      BatchListQuery batchListQuery);
}
