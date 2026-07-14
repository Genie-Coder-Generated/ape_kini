import 'package:flutter/material.dart';
import 'package:earning/domain/entities/earning_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:earning/views/widgets/earning_list_item.dart';

class EarningListBuilder extends StatelessWidget {
  const EarningListBuilder({super.key, required this.earnings});

  final List<EarningEntity> earnings;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<EarningEntity>(
      listData: earnings,
      child: (EarningEntity earning) => EarningListItem(earning: earning),
    );
  }
}
