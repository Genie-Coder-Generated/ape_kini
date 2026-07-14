import 'package:batch/data/models/batch_model.dart';
import 'package:batch/domain/entities/batch_entity.dart';

abstract class IBatchServiceFireStoreDataSource {
  Future<String?> saveBatch({
    required BatchModel batch,
    required String shopId,
    required String productId,
  });

  Future<bool> updateBatch({
    required BatchModel batch,
    required String shopId,
    required String productId,
  });

  Future<bool> deleteBatch({
    required String batchId,
    required String shopId,
    required String productId,
  });

  Future<BatchEntity?> getBatch({
    required String batchId,
    required String shopId,
    required String productId,
  });

  Future<List<BatchEntity>?> getAllBatchs({
    required String shopId,
    required String productId,
  });
}
