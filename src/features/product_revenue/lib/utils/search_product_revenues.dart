import 'package:product_revenue/domain/entities/product_revenue_entity.dart';
import 'package:reusable_list_view/extensions/list_filter_extension.dart';

List<ProductRevenueEntity> searchProductRevenues({
  required List<ProductRevenueEntity> allProductRevenues,
  String? query,
}) {
  query = query?.trim().toLowerCase() ?? '';
  if (query.isEmpty) {
    return allProductRevenues;
  }

  return allProductRevenues.filter([
    (productRevenue) => productRevenue.id,
  ], query);
}
