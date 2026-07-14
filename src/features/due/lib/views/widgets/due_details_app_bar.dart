import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:due/constants/due_txt_const.dart';

import 'due_details_app_bar_action_list.dart';

class DueDetailsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DueDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: DueTxtConst.dueDetails,
      actions: dueDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
