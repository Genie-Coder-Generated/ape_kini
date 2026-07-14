import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sell_transaction/assets/mock_data/fake_sell_transaction_data.dart';
import 'package:sell_transaction/view_models/save_sell_transaction_list_cubit/save_sell_transaction_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class SellTransactionListSaveRequestForm extends StatelessWidget {
  const SellTransactionListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveSellTransactionListCubit>()
            .saveSellTransactions(sellTransactions: fakeSellTransactions),
      ),
    );
  }
}
