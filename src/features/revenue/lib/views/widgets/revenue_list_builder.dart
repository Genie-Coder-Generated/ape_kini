import 'package:flutter/material.dart';
import 'package:revenue/domain/entities/revenue_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:revenue/views/widgets/revenue_list_item.dart';

class RevenueListBuilder extends StatelessWidget {
  const RevenueListBuilder({super.key, required this.revenues});

  final List<RevenueEntity> revenues;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<RevenueEntity>(
      listData: revenues,
      child: (RevenueEntity revenue) => RevenueListItem(revenue: revenue),
    );
  }
}
