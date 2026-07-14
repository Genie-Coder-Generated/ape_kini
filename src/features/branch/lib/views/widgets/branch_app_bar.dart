import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:branch/constants/branch_txt_const.dart';

import 'branch_app_bar_action_list.dart';

class BranchAppBar extends StatelessWidget implements PreferredSizeWidget {
  const BranchAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: BranchTxtConst.branchs,
      actions: branchAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
