import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:referral/constants/referral_txt_const.dart';

import 'referral_app_bar_action_list.dart';

class ReferralAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ReferralAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: ReferralTxtConst.referrals,
      actions: referralAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
