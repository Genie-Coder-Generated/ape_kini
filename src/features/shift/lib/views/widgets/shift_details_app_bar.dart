import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:shift/constants/shift_txt_const.dart';

import 'shift_details_app_bar_action_list.dart';

class ShiftDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const ShiftDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: ShiftTxtConst.shiftDetails,
      actions: shiftDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
