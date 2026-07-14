import 'package:re_payment/constants/re_payment_txt_const.dart';
import 'package:re_payment/view_models/edit_re_payment_cubit/edit_re_payment_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class RePaymentFormSubmitButton extends StatelessWidget {
  final String? rePaymentId;

  const RePaymentFormSubmitButton({super.key, required this.rePaymentId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditRePaymentCubit, EditRePaymentState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditRePaymentCubit>();

        return AppButton(
          title: rePaymentId == null
              ? RePaymentTxtConst.save
              : RePaymentTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitRePaymentForm(rePaymentId: rePaymentId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditRePaymentState state) {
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
