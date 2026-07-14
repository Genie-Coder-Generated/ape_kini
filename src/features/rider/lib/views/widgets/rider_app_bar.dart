import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:rider/constants/rider_txt_const.dart';

import 'rider_app_bar_action_list.dart';

class RiderAppBar extends StatelessWidget implements PreferredSizeWidget {
  const RiderAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: RiderTxtConst.riders,
      actions: riderAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
