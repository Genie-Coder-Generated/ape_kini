import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:unit/constants/unit_txt_const.dart';

import 'unit_app_bar_action_list.dart';

class UnitAppBar extends StatelessWidget implements PreferredSizeWidget {
  const UnitAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: UnitTxtConst.units,
      actions: unitAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
