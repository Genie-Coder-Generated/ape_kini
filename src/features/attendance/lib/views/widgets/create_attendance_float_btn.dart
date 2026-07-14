import 'package:flutter/material.dart';
import 'package:attendance/views/screens/attendance_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:attendance/view_models/edit_attendance_cubit/edit_attendance_cubit.dart';

class CreateAttendanceFloatBtn extends StatelessWidget {
  const CreateAttendanceFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createAttendanceHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const AttendanceEditScreen(),
        onWillPop: () => context.read<EditAttendanceCubit>().clear(),
      ).show(),
    );
  }
}
