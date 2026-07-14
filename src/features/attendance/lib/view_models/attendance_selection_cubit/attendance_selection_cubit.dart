import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:attendance/domain/entities/attendance_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:attendance/constants/attendance_router_path_const.dart';

// Attendance selection state class
part 'attendance_selection_state.dart';

// Start Attendance Selection Cubit from here
class AttendanceSelectionCubit extends Cubit<AttendanceSelectionState>
    implements Disposable {
  AttendanceSelectionCubit() : super(AttendanceSelectInitial());

  void selectAttendance({required AttendanceEntity attendanceEntity}) {
    debugPrint(
        'SelectAttendanceCubit | selectAttendance | ${attendanceEntity.toString()}');
    emit(AttendanceSelected(attendanceEntity));
  }

  void unSelectAttendance() => emit(AttendanceUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
