import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:unit/constants/unit_txt_const.dart';

import 'unit_details_app_bar_action_list.dart';

class UnitDetailsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const UnitDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: UnitTxtConst.unitDetails,
      actions: unitDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
