import 'package:attendance/applications/data/models/attendance_delete_data.dart';
import 'package:attendance/applications/data/models/attendance_form_data.dart';
import 'package:attendance/constants/attendance_txt_const.dart';
import 'package:attendance/domain/usecases/delete_attendance.dart';
import 'package:attendance/domain/usecases/save_attendance.dart';
import 'package:attendance/domain/usecases/update_attendance.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class AttendanceDataManager {
  final SaveAttendance saveAttendance;
  final UpdateAttendance updateAttendance;
  final DeleteAttendance deleteAttendance;

  AttendanceDataManager({
    required this.saveAttendance,
    required this.updateAttendance,
    required this.deleteAttendance,
  });

  Future<String?> saveAttendanceInfo({
    required AttendanceFormData attendanceFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveAttendance(
      attendanceFormData,
    );

    return eitherResponse.handleReport(
      successMsg: AttendanceTxtConst.attendanceSavedSuccessfully,
    );
  }

  Future<void> updateAttendanceInfo({
    required AttendanceFormData attendanceFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateAttendance(
      attendanceFormData,
    );

    eitherResponse.handleReport(
      successMsg: AttendanceTxtConst.attendanceUpdatedSuccessfully,
    );
  }

  Future<void> deleteAttendanceInfo({
    required AttendanceDeleteData attendanceDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteAttendance(
      attendanceDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: AttendanceTxtConst.attendanceDeletedSuccessfully,
    );
  }
}
