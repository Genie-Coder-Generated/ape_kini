import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:attendance/views/widgets/create_attendance_float_btn.dart';

import 'package:attendance/views/widgets/attendance_details_app_bar.dart';

import 'package:attendance/views/widgets/build_attendance_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:attendance/view_models/attendance_selection_cubit/attendance_selection_cubit.dart';

class AttendanceDetailsScreen extends StatelessWidget {
  const AttendanceDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<AttendanceSelectionCubit>().unSelectAttendance(),
      child: Scaffold(
        appBar: const AttendanceDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildAttendanceDetails(),
        ),
        floatingActionButton: const CreateAttendanceFloatBtn(),
      ),
    );
  }
}
