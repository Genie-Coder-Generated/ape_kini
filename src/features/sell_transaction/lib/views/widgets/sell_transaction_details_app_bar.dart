import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:sell_transaction/constants/sell_transaction_txt_const.dart';

import 'sell_transaction_details_app_bar_action_list.dart';

class SellTransactionDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const SellTransactionDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: SellTransactionTxtConst.sellTransactionDetails,
      actions: sellTransactionDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
