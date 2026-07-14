import 'package:revenue/data/models/revenue_model.dart';
import 'package:revenue/domain/entities/revenue_entity.dart';

abstract class IRevenueServiceFireStoreDataSource {
  Future<String?> saveRevenue({
    required RevenueModel revenue,
    required String shopId,
    required String branchId,
  });

  Future<bool> updateRevenue({
    required RevenueModel revenue,
    required String shopId,
    required String branchId,
  });

  Future<bool> deleteRevenue({
    required String revenueId,
    required String shopId,
    required String branchId,
  });

  Future<RevenueEntity?> getRevenue({
    required String revenueId,
    required String shopId,
    required String branchId,
  });

  Future<List<RevenueEntity>?> getAllRevenues({
    required String shopId,
    required String branchId,
  });
}
