import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:delivery_history/constants/delivery_history_txt_const.dart';

import 'delivery_history_app_bar_action_list.dart';

class DeliveryHistoryAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const DeliveryHistoryAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: DeliveryHistoryTxtConst.deliveryHistories,
      actions: deliveryHistoryAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
