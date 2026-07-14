import 'package:product_revenue/data/models/product_revenue_model.dart';
import 'package:product_revenue/domain/entities/product_revenue_entity.dart';

abstract class IProductRevenueServiceFireStoreDataSource {
  Future<String?> saveProductRevenue({
    required ProductRevenueModel productRevenue,
    required String shopId,
    required String productId,
  });

  Future<bool> updateProductRevenue({
    required ProductRevenueModel productRevenue,
    required String shopId,
    required String productId,
  });

  Future<bool> deleteProductRevenue({
    required String productRevenueId,
    required String shopId,
    required String productId,
  });

  Future<ProductRevenueEntity?> getProductRevenue({
    required String productRevenueId,
    required String shopId,
    required String productId,
  });

  Future<List<ProductRevenueEntity>?> getAllProductRevenues({
    required String shopId,
    required String productId,
  });
}
