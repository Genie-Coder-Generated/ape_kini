import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:payment_transaction/constants/payment_transaction_txt_const.dart';

import 'payment_transaction_app_bar_action_list.dart';

class PaymentTransactionAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const PaymentTransactionAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: PaymentTransactionTxtConst.paymentTransactions,
      actions: paymentTransactionAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
