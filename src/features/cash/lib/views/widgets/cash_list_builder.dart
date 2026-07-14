import 'package:flutter/material.dart';
import 'package:cash/domain/entities/cash_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:cash/views/widgets/cash_list_item.dart';

class CashListBuilder extends StatelessWidget {
  const CashListBuilder({super.key, required this.cashs});

  final List<CashEntity> cashs;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<CashEntity>(
      listData: cashs,
      child: (CashEntity cash) => CashListItem(cash: cash),
    );
  }
}
