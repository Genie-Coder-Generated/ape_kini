import 'package:sell_transaction/constants/sell_transaction_txt_const.dart';
import 'package:sell_transaction/view_models/edit_sell_transaction_cubit/edit_sell_transaction_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class SellTransactionFormSubmitButton extends StatelessWidget {
  final String? sellTransactionId;

  const SellTransactionFormSubmitButton(
      {super.key, required this.sellTransactionId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditSellTransactionCubit, EditSellTransactionState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditSellTransactionCubit>();

        return AppButton(
          title: sellTransactionId == null
              ? SellTransactionTxtConst.save
              : SellTransactionTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitSellTransactionForm(
              sellTransactionId: sellTransactionId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditSellTransactionState state) {
    if (state.formStatus is SubmissionSuccess) {
      Navigator.pop(context); // Close bottom sheet
    } else if (state.formStatus is SubmissionFailed) {
      final error = (state.formStatus as SubmissionFailed).message;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error)));
    }
  }
}
