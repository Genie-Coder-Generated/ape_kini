import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:refund_transaction/constants/refund_transaction_txt_const.dart';
import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:refund_transaction/views/widgets/refund_transaction_search_field.dart';

import 'refund_transaction_app_bar_action_list.dart';

class RefundTransactionAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const RefundTransactionAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: RefundTransactionTxtConst.refundTransactions,
      actions: refundTransactionAppBarActionList,
      bottomChild: const Padding(
        padding: EdgeInsets.all(8.0),
        child: RefundTransactionSearchField(),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 80);
}
