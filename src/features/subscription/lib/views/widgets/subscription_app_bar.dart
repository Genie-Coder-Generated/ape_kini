import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:subscription/constants/subscription_txt_const.dart';

import 'subscription_app_bar_action_list.dart';

class SubscriptionAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const SubscriptionAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: SubscriptionTxtConst.subscriptions,
      actions: subscriptionAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
