import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:inventory_adjustment/constants/inventory_adjustment_txt_const.dart';

import 'inventory_adjustment_details_app_bar_action_list.dart';

class InventoryAdjustmentDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const InventoryAdjustmentDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: InventoryAdjustmentTxtConst.inventoryAdjustmentDetails,
      actions: inventoryAdjustmentDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
