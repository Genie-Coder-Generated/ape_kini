import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:subscription/constants/subscription_txt_const.dart';

import 'subscription_details_app_bar_action_list.dart';

class SubscriptionDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const SubscriptionDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: SubscriptionTxtConst.subscriptionDetails,
      actions: subscriptionDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
