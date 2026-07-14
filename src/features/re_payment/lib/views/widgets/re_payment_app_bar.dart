import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:re_payment/constants/re_payment_txt_const.dart';

import 're_payment_app_bar_action_list.dart';

class RePaymentAppBar extends StatelessWidget implements PreferredSizeWidget {
  const RePaymentAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: RePaymentTxtConst.rePayments,
      actions: rePaymentAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
