import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:payment_ref/constants/payment_ref_txt_const.dart';

import 'payment_ref_app_bar_action_list.dart';

class PaymentRefAppBar extends StatelessWidget implements PreferredSizeWidget {
  const PaymentRefAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: PaymentRefTxtConst.paymentRefs,
      actions: paymentRefAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
