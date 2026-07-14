import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:expense/views/widgets/create_expense_float_btn.dart';

import 'package:expense/views/widgets/expense_app_bar.dart';

import 'package:expense/views/widgets/expense_list_loader.dart';

class ExpenseScreen extends StatelessWidget {
  const ExpenseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ExpenseAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const ExpenseListLoader(),
      ),
      floatingActionButton: const CreateExpenseFloatBtn(),
    );
  }
}
