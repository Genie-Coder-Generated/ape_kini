import 'package:cash/constants/cash_txt_const.dart';
import 'package:cash/view_models/edit_cash_cubit/edit_cash_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class CashFormSubmitButton extends StatelessWidget {
  final String? cashId;

  const CashFormSubmitButton({super.key, required this.cashId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditCashCubit, EditCashState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditCashCubit>();

        return AppButton(
          title: cashId == null ? CashTxtConst.save : CashTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitCashForm(cashId: cashId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditCashState state) {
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
