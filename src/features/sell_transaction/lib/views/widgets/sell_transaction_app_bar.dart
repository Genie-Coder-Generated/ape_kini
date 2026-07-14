import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sell_transaction/constants/sell_transaction_txt_const.dart';
import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:sell_transaction/views/widgets/sell_transaction_search_field.dart';

import 'sell_transaction_app_bar_action_list.dart';

class SellTransactionAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const SellTransactionAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: SellTransactionTxtConst.sellTransactions,
      actions: sellTransactionAppBarActionList,
      bottomChild: const Padding(
        padding: EdgeInsets.all(8.0),
        child: SellTransactionSearchField(),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 80);
}
