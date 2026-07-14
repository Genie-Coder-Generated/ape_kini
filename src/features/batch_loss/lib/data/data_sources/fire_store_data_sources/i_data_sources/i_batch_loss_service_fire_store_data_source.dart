import 'package:batch_loss/data/models/batch_loss_model.dart';
import 'package:batch_loss/domain/entities/batch_loss_entity.dart';

abstract class IBatchLossServiceFireStoreDataSource {
  Future<String?> saveBatchLoss({
    required BatchLossModel batchLoss,
    required String shopId,
    required String branchId,
  });

  Future<bool> updateBatchLoss({
    required BatchLossModel batchLoss,
    required String shopId,
    required String branchId,
  });

  Future<bool> deleteBatchLoss({
    required String batchLossId,
    required String shopId,
    required String branchId,
  });

  Future<BatchLossEntity?> getBatchLoss({
    required String batchLossId,
    required String shopId,
    required String branchId,
  });

  Future<List<BatchLossEntity>?> getAllBatchLosss({
    required String shopId,
    required String branchId,
  });
}
