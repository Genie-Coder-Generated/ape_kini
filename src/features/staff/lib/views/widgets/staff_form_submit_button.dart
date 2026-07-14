import 'package:staff/constants/staff_txt_const.dart';
import 'package:staff/view_models/edit_staff_cubit/edit_staff_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class StaffFormSubmitButton extends StatelessWidget {
  final String? staffId;

  const StaffFormSubmitButton({super.key, required this.staffId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditStaffCubit, EditStaffState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditStaffCubit>();

        return AppButton(
          title: staffId == null ? StaffTxtConst.save : StaffTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitStaffForm(staffId: staffId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditStaffState state) {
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
