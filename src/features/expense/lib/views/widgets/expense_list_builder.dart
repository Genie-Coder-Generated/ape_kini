import 'package:flutter/material.dart';
import 'package:expense/domain/entities/expense_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:expense/views/widgets/expense_list_item.dart';

class ExpenseListBuilder extends StatelessWidget {
  const ExpenseListBuilder({super.key, required this.expenses});

  final List<ExpenseEntity> expenses;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<ExpenseEntity>(
      listData: expenses,
      child: (ExpenseEntity expense) => ExpenseListItem(expense: expense),
    );
  }
}
