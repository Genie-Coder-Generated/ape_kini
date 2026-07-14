import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:sell_transaction/views/widgets/create_sell_transaction_float_btn.dart';

import 'package:sell_transaction/views/widgets/sell_transaction_app_bar.dart';

import 'package:sell_transaction/views/widgets/sell_transaction_list_loader.dart';

class SellTransactionScreen extends StatelessWidget {
  const SellTransactionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const SellTransactionAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const SellTransactionListLoader(),
      ),
      floatingActionButton: const CreateSellTransactionFloatBtn(),
    );
  }
}
