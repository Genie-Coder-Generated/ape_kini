import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:cash/constants/cash_txt_const.dart';

import 'cash_app_bar_action_list.dart';

class CashAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CashAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: CashTxtConst.cashs,
      actions: cashAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
