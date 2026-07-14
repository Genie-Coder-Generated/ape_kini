import 'package:attendance/applications/data/models/attendance_delete_data.dart';
import 'package:attendance/applications/data/models/attendance_form_data.dart';
import 'package:attendance/domain/entities/attendance_entity.dart';

abstract class IAttendanceDataBuilder {
  /// Builds form data for saving or updating
  AttendanceFormData? buildFormData({
    required AttendanceEntity? attendanceEntity,
    required String? shopId,
  });

  /// Builds delete request data
  AttendanceDeleteData? buildDeleteData({
    required String? attendanceId,
    required String? shopId,
  });
}
