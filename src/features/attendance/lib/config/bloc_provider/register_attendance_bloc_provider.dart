import 'package:attendance/view_models/attendance_list_cubit/attendance_list_cubit.dart';
import 'package:attendance/view_models/attendance_selection_cubit/attendance_selection_cubit.dart';
import 'package:attendance/view_models/edit_attendance_cubit/edit_attendance_cubit.dart';
import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:attendance/attendance.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:attendance/view_models/save_attendance_list_cubit/save_attendance_list_cubit.dart';



abstract final class AttendanceBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Attendance Bloc Provider ------
    BlocProvider<AttendanceSelectionCubit>.value(
      value: sl<AttendanceSelectionCubit>(),
    ),
    BlocProvider<EditAttendanceCubit>(
      create: (BuildContext context) => sl<EditAttendanceCubit>(),
    ),
    BlocProvider<AttendanceListCubit>(
      create: (BuildContext context) => sl<AttendanceListCubit>(),
    ),
    BlocProvider<SaveAttendanceListCubit>(
      create: (BuildContext context) => sl<SaveAttendanceListCubit>(),
    ),
    
  ];
}