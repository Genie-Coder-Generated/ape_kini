import 'package:salary/constants/salary_txt_const.dart';
import 'package:salary/view_models/edit_salary_cubit/edit_salary_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class SalaryFormSubmitButton extends StatelessWidget {
  final String? salaryId;

  const SalaryFormSubmitButton({super.key, required this.salaryId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditSalaryCubit, EditSalaryState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditSalaryCubit>();

        return AppButton(
          title: salaryId == null ? SalaryTxtConst.save : SalaryTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitSalaryForm(salaryId: salaryId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditSalaryState state) {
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
