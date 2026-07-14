import 'package:selling_unit_revenue/data/models/selling_unit_revenue_model.dart';
import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';

abstract class ISellingUnitRevenueServiceFireStoreDataSource {
  Future<String?> saveSellingUnitRevenue({
    required SellingUnitRevenueModel sellingUnitRevenue,
    required String shopId,
    required String productId,
  });

  Future<bool> updateSellingUnitRevenue({
    required SellingUnitRevenueModel sellingUnitRevenue,
    required String shopId,
    required String productId,
  });

  Future<bool> deleteSellingUnitRevenue({
    required String sellingUnitRevenueId,
    required String shopId,
    required String productId,
  });

  Future<SellingUnitRevenueEntity?> getSellingUnitRevenue({
    required String sellingUnitRevenueId,
    required String shopId,
    required String productId,
  });

  Future<List<SellingUnitRevenueEntity>?> getAllSellingUnitRevenues({
    required String shopId,
    required String productId,
  });
}
