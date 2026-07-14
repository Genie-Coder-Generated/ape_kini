import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:attendance/applications/data/models/attendance_form_data.dart';
import 'package:attendance/applications/data/models/attendance_delete_data.dart';
import 'package:attendance/applications/data/models/attendance_list_query.dart';
import 'package:attendance/applications/data/models/attendance_query.dart';

import '../../entities/attendance_entity.dart';

abstract class IAttendanceRepository {
  Future<Either<IFailure, String>> saveAttendance(
      AttendanceFormData attendanceFormData);
  Future<Either<IFailure, bool>> updateAttendance(
      AttendanceFormData attendanceFormData);
  Future<Either<IFailure, bool>> deleteAttendance(
      AttendanceDeleteData attendanceDeleteData);
  Future<Either<IFailure, AttendanceEntity>> getAttendance(
      AttendanceQuery attendanceQuery);

  Future<Either<IFailure, List<AttendanceEntity>>> getAllAttendances(
      AttendanceListQuery attendanceListQuery);
}
