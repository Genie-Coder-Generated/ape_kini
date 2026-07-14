import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:rider/constants/rider_txt_const.dart';

import 'rider_details_app_bar_action_list.dart';

class RiderDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const RiderDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: RiderTxtConst.riderDetails,
      actions: riderDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
