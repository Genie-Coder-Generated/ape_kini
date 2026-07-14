import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:system_announcement/constants/system_announcement_txt_const.dart';

import 'system_announcement_details_app_bar_action_list.dart';

class SystemAnnouncementDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const SystemAnnouncementDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: SystemAnnouncementTxtConst.systemAnnouncementDetails,
      actions: systemAnnouncementDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
