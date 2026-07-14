import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:activity_log/constants/activity_log_txt_const.dart';

import 'activity_log_details_app_bar_action_list.dart';

class ActivityLogDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const ActivityLogDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: ActivityLogTxtConst.activityLogDetails,
      actions: activityLogDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
