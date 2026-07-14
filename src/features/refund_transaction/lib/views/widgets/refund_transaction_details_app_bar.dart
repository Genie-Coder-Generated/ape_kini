import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:refund_transaction/constants/refund_transaction_txt_const.dart';

import 'refund_transaction_details_app_bar_action_list.dart';

class RefundTransactionDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const RefundTransactionDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: RefundTransactionTxtConst.refundTransactionDetails,
      actions: refundTransactionDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
