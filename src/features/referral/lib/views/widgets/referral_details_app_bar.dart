import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:referral/constants/referral_txt_const.dart';

import 'referral_details_app_bar_action_list.dart';

class ReferralDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const ReferralDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: ReferralTxtConst.referralDetails,
      actions: referralDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
