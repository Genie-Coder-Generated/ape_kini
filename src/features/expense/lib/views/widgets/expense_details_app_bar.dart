import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:expense/constants/expense_txt_const.dart';

import 'expense_details_app_bar_action_list.dart';

class ExpenseDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const ExpenseDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: ExpenseTxtConst.expenseDetails,
      actions: expenseDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
