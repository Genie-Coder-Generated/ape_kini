import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:delivery_item/constants/delivery_item_txt_const.dart';

import 'delivery_item_details_app_bar_action_list.dart';

class DeliveryItemDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const DeliveryItemDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: DeliveryItemTxtConst.deliveryItemDetails,
      actions: deliveryItemDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
