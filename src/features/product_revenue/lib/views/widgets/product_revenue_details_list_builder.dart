import 'package:flutter/material.dart';
import 'package:product_revenue/domain/entities/product_revenue_entity.dart';
import 'package:product_revenue/views/widgets/product_revenue_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class ProductRevenueDetailsListBuilder extends StatelessWidget {
  const ProductRevenueDetailsListBuilder(
      {super.key, required this.productRevenues});

  final List<ProductRevenueEntity> productRevenues;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<ProductRevenueEntity>(
      child: Column(
        children: productRevenues
            .map((ProductRevenueEntity productRevenue) =>
                ProductRevenueDetailsListItem(productRevenue: productRevenue))
            .toList(),
      ),
    );
  }
}
