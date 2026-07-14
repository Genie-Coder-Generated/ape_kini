import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:shift/constants/shift_txt_const.dart';

import 'shift_app_bar_action_list.dart';

class ShiftAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ShiftAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: ShiftTxtConst.shifts,
      actions: shiftAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
