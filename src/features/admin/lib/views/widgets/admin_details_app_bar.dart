import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:admin/constants/admin_txt_const.dart';

import 'admin_details_app_bar_action_list.dart';

class AdminDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const AdminDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: AdminTxtConst.adminDetails,
      actions: adminDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
