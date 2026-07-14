import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:delivery_history/constants/delivery_history_txt_const.dart';

import 'delivery_history_details_app_bar_action_list.dart';

class DeliveryHistoryDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const DeliveryHistoryDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: DeliveryHistoryTxtConst.deliveryHistoryDetails,
      actions: deliveryHistoryDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
