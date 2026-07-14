import 'package:flutter/material.dart';
import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';
import 'package:selling_unit_revenue/views/widgets/selling_unit_revenue_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class SellingUnitRevenueDetailsListBuilder extends StatelessWidget {
  const SellingUnitRevenueDetailsListBuilder(
      {super.key, required this.sellingUnitRevenues});

  final List<SellingUnitRevenueEntity> sellingUnitRevenues;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<
        SellingUnitRevenueEntity>(
      child: Column(
        children: sellingUnitRevenues
            .map((SellingUnitRevenueEntity sellingUnitRevenue) =>
                SellingUnitRevenueDetailsListItem(
                    sellingUnitRevenue: sellingUnitRevenue))
            .toList(),
      ),
    );
  }
}
