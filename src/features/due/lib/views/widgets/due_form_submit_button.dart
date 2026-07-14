import 'package:due/constants/due_txt_const.dart';
import 'package:due/view_models/edit_due_cubit/edit_due_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class DueFormSubmitButton extends StatelessWidget {
  final String? dueId;

  const DueFormSubmitButton({super.key, required this.dueId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditDueCubit, EditDueState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditDueCubit>();

        return AppButton(
          title: dueId == null ? DueTxtConst.save : DueTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitDueForm(dueId: dueId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditDueState state) {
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
