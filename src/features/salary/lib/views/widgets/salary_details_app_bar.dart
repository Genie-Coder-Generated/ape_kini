import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:salary/constants/salary_txt_const.dart';

import 'salary_details_app_bar_action_list.dart';

class SalaryDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const SalaryDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: SalaryTxtConst.salaryDetails,
      actions: salaryDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
