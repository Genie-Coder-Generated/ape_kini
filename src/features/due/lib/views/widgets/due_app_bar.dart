import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:due/constants/due_txt_const.dart';

import 'due_app_bar_action_list.dart';

class DueAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DueAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: DueTxtConst.dues,
      actions: dueAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
