import 'package:refund_transaction/constants/refund_transaction_txt_const.dart';
import 'package:refund_transaction/view_models/edit_refund_transaction_cubit/edit_refund_transaction_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class RefundTransactionFormSubmitButton extends StatelessWidget {
  final String? refundTransactionId;

  const RefundTransactionFormSubmitButton(
      {super.key, required this.refundTransactionId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditRefundTransactionCubit, EditRefundTransactionState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditRefundTransactionCubit>();

        return AppButton(
          title: refundTransactionId == null
              ? RefundTransactionTxtConst.save
              : RefundTransactionTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitRefundTransactionForm(
              refundTransactionId: refundTransactionId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditRefundTransactionState state) {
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
