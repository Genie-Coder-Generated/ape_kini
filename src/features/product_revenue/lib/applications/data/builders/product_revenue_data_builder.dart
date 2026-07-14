import 'package:product_revenue/applications/data/models/product_revenue_delete_data.dart';
import 'package:product_revenue/applications/data/models/product_revenue_form_data.dart';
import 'package:product_revenue/domain/entities/product_revenue_entity.dart';

import 'i_builder/i_product_revenue_data_builder.dart';

class ProductRevenueDataBuilder implements IProductRevenueDataBuilder {
  const ProductRevenueDataBuilder();

  @override
  ProductRevenueFormData? buildFormData({
    required ProductRevenueEntity? productRevenueEntity,
    required String? shopId,
    required String? productId,
  }) {
    if (productRevenueEntity == null ||
        shopId == null ||
        shopId.isEmpty ||
        productId == null ||
        productId.isEmpty) {
      return null;
    }

    return ProductRevenueFormData(
      productRevenueEntity: productRevenueEntity,
      shopId: shopId,
      productId: productId,
    );
  }

  @override
  ProductRevenueDeleteData? buildDeleteData({
    required String? productRevenueId,
    required String? shopId,
    required String? productId,
  }) {
    if (productRevenueId == null ||
        shopId == null ||
        shopId.isEmpty ||
        productId == null ||
        productId.isEmpty) {
      return null;
    }

    return ProductRevenueDeleteData(
      productRevenueId: productRevenueId,
      shopId: shopId,
      productId: productId,
    );
  }
}
