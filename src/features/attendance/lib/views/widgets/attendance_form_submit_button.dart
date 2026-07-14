import 'package:attendance/constants/attendance_txt_const.dart';
import 'package:attendance/view_models/edit_attendance_cubit/edit_attendance_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class AttendanceFormSubmitButton extends StatelessWidget {
  final String? attendanceId;

  const AttendanceFormSubmitButton({super.key, required this.attendanceId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditAttendanceCubit, EditAttendanceState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditAttendanceCubit>();

        return AppButton(
          title: attendanceId == null
              ? AttendanceTxtConst.save
              : AttendanceTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () =>
              cubit.submitAttendanceForm(attendanceId: attendanceId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditAttendanceState state) {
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
