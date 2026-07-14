import 'package:flutter/material.dart';
import 'package:cash/domain/entities/cash_entity.dart';
import 'package:cash/views/widgets/cash_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class CashDetailsListBuilder extends StatelessWidget {
  const CashDetailsListBuilder({super.key, required this.cashs});

  final List<CashEntity> cashs;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<CashEntity>(
      child: Column(
        children: cashs
            .map((CashEntity cash) => CashDetailsListItem(cash: cash))
            .toList(),
      ),
    );
  }
}
