import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:inventory/constants/inventory_txt_const.dart';

import 'inventory_details_app_bar_action_list.dart';

class InventoryDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const InventoryDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: InventoryTxtConst.inventoryDetails,
      actions: inventoryDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
