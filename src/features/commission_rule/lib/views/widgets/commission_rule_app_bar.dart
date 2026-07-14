import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:commission_rule/constants/commission_rule_txt_const.dart';

import 'commission_rule_app_bar_action_list.dart';

class CommissionRuleAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const CommissionRuleAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: CommissionRuleTxtConst.commissionRules,
      actions: commissionRuleAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
