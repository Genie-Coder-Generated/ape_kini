import 'package:attendance/data/enums/attendance_status.dart';

import 'package:attendance/domain/entities/attendance_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class AttendanceFormManager {
  AttendanceFormManager({
    required this.workingHoursFieldCubit,
    required this.attendanceStatusFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit workingHoursFieldCubit;

  final EnumOptionCubit<AttendanceStatus> attendanceStatusFieldCubit;

  // ------- Getters -------

  TextFieldCubit get workingHoursCubit => workingHoursFieldCubit;

  EnumOptionCubit<AttendanceStatus> get attendanceStatusCubit =>
      attendanceStatusFieldCubit;

  // ------- Value getters -------

  double? get workingHours => workingHoursFieldCubit.state.value?.toDouble();

  AttendanceStatus? get attendanceStatus =>
      attendanceStatusFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    workingHoursFieldCubit.clear();

    attendanceStatusFieldCubit.unSelectOption();

    debugPrint('AttendanceFormManager | clear |'
        '\n workingHours: ${workingHoursFieldCubit.state.value}'
        '\n attendanceStatus: ${attendanceStatusFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get AttendanceEntity from form -------
  AttendanceEntity? getAttendanceEntity({
    String? attendanceId,
  }) {
    // Validation is only required if creating a new attendance
    final bool isCreating = attendanceId == null;

    if (!validate(isCreating: isCreating)) return null;

    return AttendanceEntity(
      id: attendanceId,
      workingHours: workingHours,
      createdAt: isCreating ? DateTime.now() : null,
      date: DateTime.now(),
      checkIn: DateTime.now(),
      checkOut: DateTime.now(),
      attendanceStatus: attendanceStatus,
    );
  }
}
