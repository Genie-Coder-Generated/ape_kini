import 'package:flutter/material.dart';
import 'package:earning/domain/entities/earning_entity.dart';
import 'package:earning/views/widgets/earning_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class EarningDetailsListBuilder extends StatelessWidget {
  const EarningDetailsListBuilder({super.key, required this.earnings});

  final List<EarningEntity> earnings;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<EarningEntity>(
      child: Column(
        children: earnings
            .map((EarningEntity earning) =>
                EarningDetailsListItem(earning: earning))
            .toList(),
      ),
    );
  }
}
