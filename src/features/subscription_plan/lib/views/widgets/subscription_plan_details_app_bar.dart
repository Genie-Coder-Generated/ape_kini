import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:subscription_plan/constants/subscription_plan_txt_const.dart';

import 'subscription_plan_details_app_bar_action_list.dart';

class SubscriptionPlanDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const SubscriptionPlanDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: SubscriptionPlanTxtConst.subscriptionPlanDetails,
      actions: subscriptionPlanDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
