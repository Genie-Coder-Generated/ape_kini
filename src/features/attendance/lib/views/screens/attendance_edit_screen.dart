import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:attendance/view_models/edit_attendance_cubit/edit_attendance_cubit.dart';
import 'package:attendance/view_models/attendance_selection_cubit/attendance_selection_cubit.dart';
import 'package:attendance/domain/entities/attendance_entity.dart';
import 'package:attendance/views/widgets/attendance_edit_form.dart';

class AttendanceEditScreen extends StatelessWidget {
  const AttendanceEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AttendanceSelectionCubit, AttendanceSelectionState>(
      builder: (context, state) {
        final AttendanceEntity? attendance = _getSelectedAttendance(state);

        return WidgetInitializer<AttendanceEntity?>(
          args: attendance,
          onInit: (entity) =>
              context.read<EditAttendanceCubit>().initialize(entity),
          // Attendance Edit Form to Add or Update Attendance Info
          child: AttendanceEditForm(attendance: attendance),
        );
      },
    );
  }

  AttendanceEntity? _getSelectedAttendance(AttendanceSelectionState state) {
    return state is AttendanceSelected ? state.attendanceEntity : null;
  }
}
