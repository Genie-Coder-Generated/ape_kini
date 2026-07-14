import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment_transaction/assets/mock_data/fake_payment_transaction_data.dart';
import 'package:payment_transaction/view_models/save_payment_transaction_list_cubit/save_payment_transaction_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class PaymentTransactionListSaveRequestForm extends StatelessWidget {
  const PaymentTransactionListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SavePaymentTransactionListCubit>()
            .savePaymentTransactions(
                paymentTransactions: fakePaymentTransactions),
      ),
    );
  }
}
