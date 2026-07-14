import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:subscription_plan/constants/subscription_plan_txt_const.dart';

import 'subscription_plan_app_bar_action_list.dart';

class SubscriptionPlanAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const SubscriptionPlanAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: SubscriptionPlanTxtConst.subscriptionPlans,
      actions: subscriptionPlanAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
