import 'package:issue/constants/issue_txt_const.dart';
import 'package:issue/view_models/edit_issue_cubit/edit_issue_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class IssueFormSubmitButton extends StatelessWidget {
  final String? issueId;

  const IssueFormSubmitButton({super.key, required this.issueId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditIssueCubit, EditIssueState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditIssueCubit>();

        return AppButton(
          title: issueId == null ? IssueTxtConst.save : IssueTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitIssueForm(issueId: issueId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditIssueState state) {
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
