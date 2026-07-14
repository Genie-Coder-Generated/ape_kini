import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:cash/constants/cash_txt_const.dart';

import 'cash_details_app_bar_action_list.dart';

class CashDetailsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CashDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: CashTxtConst.cashDetails,
      actions: cashDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
