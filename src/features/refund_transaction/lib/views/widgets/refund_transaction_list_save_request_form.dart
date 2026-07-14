import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:refund_transaction/assets/mock_data/fake_refund_transaction_data.dart';
import 'package:refund_transaction/view_models/save_refund_transaction_list_cubit/save_refund_transaction_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class RefundTransactionListSaveRequestForm extends StatelessWidget {
  const RefundTransactionListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveRefundTransactionListCubit>()
            .saveRefundTransactions(refundTransactions: fakeRefundTransactions),
      ),
    );
  }
}
