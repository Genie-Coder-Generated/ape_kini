import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:selling_unit_revenue/constants/selling_unit_revenue_txt_const.dart';

import 'selling_unit_revenue_app_bar_action_list.dart';

class SellingUnitRevenueAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const SellingUnitRevenueAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: SellingUnitRevenueTxtConst.sellingUnitRevenues,
      actions: sellingUnitRevenueAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
