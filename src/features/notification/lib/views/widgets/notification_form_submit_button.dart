import 'package:notification/constants/notification_txt_const.dart';
import 'package:notification/view_models/edit_notification_cubit/edit_notification_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class NotificationFormSubmitButton extends StatelessWidget {
  final String? notificationId;

  const NotificationFormSubmitButton({super.key, required this.notificationId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditNotificationCubit, EditNotificationState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditNotificationCubit>();

        return AppButton(
          title: notificationId == null
              ? NotificationTxtConst.save
              : NotificationTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () =>
              cubit.submitNotificationForm(notificationId: notificationId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditNotificationState state) {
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
