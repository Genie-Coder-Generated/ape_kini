import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense/constants/expense_txt_const.dart';
import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:expense/views/widgets/expense_search_field.dart';

import 'expense_app_bar_action_list.dart';

class ExpenseAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ExpenseAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: ExpenseTxtConst.expenses,
      actions: expenseAppBarActionList,
      bottomChild: const Padding(
        padding: EdgeInsets.all(8.0),
        child: ExpenseSearchField(),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 80);
}
