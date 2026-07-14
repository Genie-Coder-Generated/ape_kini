import 'package:flutter/material.dart';
import 'package:revenue/domain/entities/revenue_entity.dart';
import 'package:revenue/views/widgets/revenue_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class RevenueDetailsListBuilder extends StatelessWidget {
  const RevenueDetailsListBuilder({super.key, required this.revenues});

  final List<RevenueEntity> revenues;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<RevenueEntity>(
      child: Column(
        children: revenues
            .map((RevenueEntity revenue) =>
                RevenueDetailsListItem(revenue: revenue))
            .toList(),
      ),
    );
  }
}
