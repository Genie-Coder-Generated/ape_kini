import 'package:withdrawal_request/constants/withdrawal_request_txt_const.dart';
import 'package:withdrawal_request/view_models/edit_withdrawal_request_cubit/edit_withdrawal_request_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class WithdrawalRequestFormSubmitButton extends StatelessWidget {
  final String? withdrawalRequestId;

  const WithdrawalRequestFormSubmitButton(
      {super.key, required this.withdrawalRequestId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditWithdrawalRequestCubit, EditWithdrawalRequestState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditWithdrawalRequestCubit>();

        return AppButton(
          title: withdrawalRequestId == null
              ? WithdrawalRequestTxtConst.save
              : WithdrawalRequestTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitWithdrawalRequestForm(
              withdrawalRequestId: withdrawalRequestId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditWithdrawalRequestState state) {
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
