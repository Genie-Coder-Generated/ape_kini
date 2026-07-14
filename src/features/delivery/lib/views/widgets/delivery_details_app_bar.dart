import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:delivery/constants/delivery_txt_const.dart';

import 'delivery_details_app_bar_action_list.dart';

class DeliveryDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const DeliveryDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: DeliveryTxtConst.deliveryDetails,
      actions: deliveryDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
