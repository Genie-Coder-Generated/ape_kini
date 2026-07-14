import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:order_item/constants/order_item_txt_const.dart';

import 'order_item_details_app_bar_action_list.dart';

class OrderItemDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const OrderItemDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: OrderItemTxtConst.orderItemDetails,
      actions: orderItemDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
