import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:withdrawal_request/constants/withdrawal_request_txt_const.dart';

import 'withdrawal_request_app_bar_action_list.dart';

class WithdrawalRequestAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const WithdrawalRequestAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: WithdrawalRequestTxtConst.withdrawalRequests,
      actions: withdrawalRequestAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
