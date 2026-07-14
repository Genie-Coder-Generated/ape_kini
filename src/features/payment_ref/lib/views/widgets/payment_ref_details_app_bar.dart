import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:payment_ref/constants/payment_ref_txt_const.dart';

import 'payment_ref_details_app_bar_action_list.dart';

class PaymentRefDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const PaymentRefDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: PaymentRefTxtConst.paymentRefDetails,
      actions: paymentRefDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
