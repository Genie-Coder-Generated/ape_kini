import 'package:flutter/material.dart';
import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:selling_unit_revenue/views/widgets/selling_unit_revenue_list_item.dart';

class SellingUnitRevenueListBuilder extends StatelessWidget {
  const SellingUnitRevenueListBuilder(
      {super.key, required this.sellingUnitRevenues});

  final List<SellingUnitRevenueEntity> sellingUnitRevenues;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<SellingUnitRevenueEntity>(
      listData: sellingUnitRevenues,
      child: (SellingUnitRevenueEntity sellingUnitRevenue) =>
          SellingUnitRevenueListItem(sellingUnitRevenue: sellingUnitRevenue),
    );
  }
}
