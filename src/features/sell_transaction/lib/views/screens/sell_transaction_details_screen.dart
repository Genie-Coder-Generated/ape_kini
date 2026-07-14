import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:sell_transaction/views/widgets/create_sell_transaction_float_btn.dart';

import 'package:sell_transaction/views/widgets/sell_transaction_details_app_bar.dart';

import 'package:sell_transaction/views/widgets/build_sell_transaction_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sell_transaction/view_models/sell_transaction_selection_cubit/sell_transaction_selection_cubit.dart';

class SellTransactionDetailsScreen extends StatelessWidget {
  const SellTransactionDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) => context
          .read<SellTransactionSelectionCubit>()
          .unSelectSellTransaction(),
      child: Scaffold(
        appBar: const SellTransactionDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildSellTransactionDetails(),
        ),
        floatingActionButton: const CreateSellTransactionFloatBtn(),
      ),
    );
  }
}
