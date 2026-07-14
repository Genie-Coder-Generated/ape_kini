import 'package:product_revenue/applications/data/models/product_revenue_delete_data.dart';
import 'package:product_revenue/applications/data/models/product_revenue_form_data.dart';
import 'package:product_revenue/domain/entities/product_revenue_entity.dart';

abstract class IProductRevenueDataBuilder {
  /// Builds form data for saving or updating
  ProductRevenueFormData? buildFormData({
    required ProductRevenueEntity? productRevenueEntity,
    required String? shopId,
    required String? productId,
  });

  /// Builds delete request data
  ProductRevenueDeleteData? buildDeleteData({
    required String? productRevenueId,
    required String? shopId,
    required String? productId,
  });
}
