import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:attendance/assets/mock_data/fake_attendance_data.dart';
import 'package:attendance/view_models/save_attendance_list_cubit/save_attendance_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class AttendanceListSaveRequestForm extends StatelessWidget {
  const AttendanceListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveAttendanceListCubit>()
            .saveAttendances(attendances: fakeAttendances),
      ),
    );
  }
}
