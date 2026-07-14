import 'package:system_announcement/constants/system_announcement_txt_const.dart';
import 'package:system_announcement/view_models/edit_system_announcement_cubit/edit_system_announcement_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class SystemAnnouncementFormSubmitButton extends StatelessWidget {
  final String? systemAnnouncementId;

  const SystemAnnouncementFormSubmitButton(
      {super.key, required this.systemAnnouncementId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditSystemAnnouncementCubit,
        EditSystemAnnouncementState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditSystemAnnouncementCubit>();

        return AppButton(
          title: systemAnnouncementId == null
              ? SystemAnnouncementTxtConst.save
              : SystemAnnouncementTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitSystemAnnouncementForm(
              systemAnnouncementId: systemAnnouncementId),
        );
      },
    );
  }

  void _handleListener(
      BuildContext context, EditSystemAnnouncementState state) {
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
