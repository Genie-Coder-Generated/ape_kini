import 'package:flutter/material.dart';
import 'package:product_revenue/domain/entities/product_revenue_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:product_revenue/views/widgets/product_revenue_list_item.dart';

class ProductRevenueListBuilder extends StatelessWidget {
  const ProductRevenueListBuilder({super.key, required this.productRevenues});

  final List<ProductRevenueEntity> productRevenues;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<ProductRevenueEntity>(
      listData: productRevenues,
      child: (ProductRevenueEntity productRevenue) =>
          ProductRevenueListItem(productRevenue: productRevenue),
    );
  }
}
