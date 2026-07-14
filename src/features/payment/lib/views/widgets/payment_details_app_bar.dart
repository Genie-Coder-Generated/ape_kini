import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:payment/constants/payment_txt_const.dart';

import 'payment_details_app_bar_action_list.dart';

class PaymentDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const PaymentDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: PaymentTxtConst.paymentDetails,
      actions: paymentDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
