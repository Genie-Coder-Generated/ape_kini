import 'package:batch/constants/batch_txt_const.dart';
import 'package:batch/view_models/edit_batch_cubit/edit_batch_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class BatchFormSubmitButton extends StatelessWidget {
  final String? batchId;

  const BatchFormSubmitButton({super.key, required this.batchId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditBatchCubit, EditBatchState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditBatchCubit>();

        return AppButton(
          title: batchId == null ? BatchTxtConst.save : BatchTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitBatchForm(batchId: batchId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditBatchState state) {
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
