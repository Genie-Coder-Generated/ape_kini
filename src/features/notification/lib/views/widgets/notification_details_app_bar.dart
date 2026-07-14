import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:notification/constants/notification_txt_const.dart';

import 'notification_details_app_bar_action_list.dart';

class NotificationDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const NotificationDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: NotificationTxtConst.notificationDetails,
      actions: notificationDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
