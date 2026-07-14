import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense/view_models/edit_expense_cubit/edit_expense_cubit.dart';
import 'package:expense/view_models/expense_selection_cubit/expense_selection_cubit.dart';
import 'package:expense/domain/entities/expense_entity.dart';
import 'package:expense/views/widgets/expense_edit_form.dart';

class ExpenseEditScreen extends StatelessWidget {
  const ExpenseEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExpenseSelectionCubit, ExpenseSelectionState>(
      builder: (context, state) {
        final ExpenseEntity? expense = _getSelectedExpense(state);

        return WidgetInitializer<ExpenseEntity?>(
          args: expense,
          onInit: (entity) =>
              context.read<EditExpenseCubit>().initialize(entity),
          // Expense Edit Form to Add or Update Expense Info
          child: ExpenseEditForm(expense: expense),
        );
      },
    );
  }

  ExpenseEntity? _getSelectedExpense(ExpenseSelectionState state) {
    return state is ExpenseSelected ? state.expenseEntity : null;
  }
}
