import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:expense/views/widgets/create_expense_float_btn.dart';

import 'package:expense/views/widgets/expense_details_app_bar.dart';

import 'package:expense/views/widgets/build_expense_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense/view_models/expense_selection_cubit/expense_selection_cubit.dart';

class ExpenseDetailsScreen extends StatelessWidget {
  const ExpenseDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<ExpenseSelectionCubit>().unSelectExpense(),
      child: Scaffold(
        appBar: const ExpenseDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildExpenseDetails(),
        ),
        floatingActionButton: const CreateExpenseFloatBtn(),
      ),
    );
  }
}
