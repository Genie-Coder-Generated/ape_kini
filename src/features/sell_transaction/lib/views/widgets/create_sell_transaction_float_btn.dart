import 'package:flutter/material.dart';
import 'package:sell_transaction/views/screens/sell_transaction_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sell_transaction/view_models/edit_sell_transaction_cubit/edit_sell_transaction_cubit.dart';

class CreateSellTransactionFloatBtn extends StatelessWidget {
  const CreateSellTransactionFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createSellTransactionHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const SellTransactionEditScreen(),
        onWillPop: () => context.read<EditSellTransactionCubit>().clear(),
      ).show(),
    );
  }
}
