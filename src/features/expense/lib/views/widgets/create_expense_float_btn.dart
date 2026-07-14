import 'package:flutter/material.dart';
import 'package:expense/views/screens/expense_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense/view_models/edit_expense_cubit/edit_expense_cubit.dart';

class CreateExpenseFloatBtn extends StatelessWidget {
  const CreateExpenseFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createExpenseHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const ExpenseEditScreen(),
        onWillPop: () => context.read<EditExpenseCubit>().clear(),
      ).show(),
    );
  }
}
