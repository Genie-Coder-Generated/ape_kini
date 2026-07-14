import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:earning/constants/earning_txt_const.dart';

import 'earning_details_app_bar_action_list.dart';

class EarningDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const EarningDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: EarningTxtConst.earningDetails,
      actions: earningDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
