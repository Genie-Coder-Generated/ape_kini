import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense/domain/entities/expense_entity.dart';
import 'package:expense/view_models/expense_selection_cubit/expense_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class ExpenseListItem extends StatelessWidget {
  const ExpenseListItem({super.key, required this.expense});

  final ExpenseEntity expense;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.2,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListTile(
          onTap: () => context
              .read<ExpenseSelectionCubit>()
              .selectExpense(expenseEntity: expense),
          leading: AppCircleAvatar(imageSource: expense.receiptUrl),
          title: Text(
            expense.title ?? 'Title',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            expense.description ?? 'Description',
            style: AppTextStyles.subtitle,
          ),
          trailing: Text(
            expense.amount?.toFormattedString() ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
