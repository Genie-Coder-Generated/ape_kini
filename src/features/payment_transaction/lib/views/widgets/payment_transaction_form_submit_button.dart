import 'package:payment_transaction/constants/payment_transaction_txt_const.dart';
import 'package:payment_transaction/view_models/edit_payment_transaction_cubit/edit_payment_transaction_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class PaymentTransactionFormSubmitButton extends StatelessWidget {
  final String? paymentTransactionId;

  const PaymentTransactionFormSubmitButton(
      {super.key, required this.paymentTransactionId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditPaymentTransactionCubit,
        EditPaymentTransactionState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditPaymentTransactionCubit>();

        return AppButton(
          title: paymentTransactionId == null
              ? PaymentTransactionTxtConst.save
              : PaymentTransactionTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitPaymentTransactionForm(
              paymentTransactionId: paymentTransactionId),
        );
      },
    );
  }

  void _handleListener(
      BuildContext context, EditPaymentTransactionState state) {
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
