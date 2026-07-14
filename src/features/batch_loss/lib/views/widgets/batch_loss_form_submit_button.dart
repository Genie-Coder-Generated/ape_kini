import 'package:batch_loss/constants/batch_loss_txt_const.dart';
import 'package:batch_loss/view_models/edit_batch_loss_cubit/edit_batch_loss_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class BatchLossFormSubmitButton extends StatelessWidget {
  final String? batchLossId;

  const BatchLossFormSubmitButton({super.key, required this.batchLossId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditBatchLossCubit, EditBatchLossState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditBatchLossCubit>();

        return AppButton(
          title: batchLossId == null
              ? BatchLossTxtConst.save
              : BatchLossTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitBatchLossForm(batchLossId: batchLossId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditBatchLossState state) {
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
