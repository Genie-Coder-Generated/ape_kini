import 'package:earning/constants/earning_txt_const.dart';
import 'package:earning/view_models/edit_earning_cubit/edit_earning_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class EarningFormSubmitButton extends StatelessWidget {
  final String? earningId;

  const EarningFormSubmitButton({super.key, required this.earningId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditEarningCubit, EditEarningState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditEarningCubit>();

        return AppButton(
          title:
              earningId == null ? EarningTxtConst.save : EarningTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitEarningForm(earningId: earningId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditEarningState state) {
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
