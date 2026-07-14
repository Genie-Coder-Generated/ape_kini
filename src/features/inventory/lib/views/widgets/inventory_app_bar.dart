import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory/constants/inventory_txt_const.dart';
import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:inventory/views/widgets/inventory_search_field.dart';

import 'inventory_app_bar_action_list.dart';

class InventoryAppBar extends StatelessWidget implements PreferredSizeWidget {
  const InventoryAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: InventoryTxtConst.inventories,
      actions: inventoryAppBarActionList,
      bottomChild: const Padding(
        padding: EdgeInsets.all(8.0),
        child: InventorySearchField(),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 80);
}
