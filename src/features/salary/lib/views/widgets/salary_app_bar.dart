import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:salary/constants/salary_txt_const.dart';

import 'salary_app_bar_action_list.dart';

class SalaryAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SalaryAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: SalaryTxtConst.salaries,
      actions: salaryAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
