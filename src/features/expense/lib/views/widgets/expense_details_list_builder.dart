import 'package:flutter/material.dart';
import 'package:expense/domain/entities/expense_entity.dart';
import 'package:expense/views/widgets/expense_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class ExpenseDetailsListBuilder extends StatelessWidget {
  const ExpenseDetailsListBuilder({super.key, required this.expenses});

  final List<ExpenseEntity> expenses;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<ExpenseEntity>(
      child: Column(
        children: expenses
            .map((ExpenseEntity expense) =>
                ExpenseDetailsListItem(expense: expense))
            .toList(),
      ),
    );
  }
}
