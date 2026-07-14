import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:issue/constants/issue_txt_const.dart';

import 'issue_app_bar_action_list.dart';

class IssueAppBar extends StatelessWidget implements PreferredSizeWidget {
  const IssueAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: IssueTxtConst.issues,
      actions: issueAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
