import 'package:attendance/applications/data/models/attendance_delete_data.dart';
import 'package:attendance/applications/data/models/attendance_form_data.dart';
import 'package:attendance/domain/entities/attendance_entity.dart';

import 'i_builder/i_attendance_data_builder.dart';

class AttendanceDataBuilder implements IAttendanceDataBuilder {
  const AttendanceDataBuilder();

  @override
  AttendanceFormData? buildFormData({
    required AttendanceEntity? attendanceEntity,
    required String? shopId,
  }) {
    if (attendanceEntity == null || shopId == null || shopId.isEmpty) {
      return null;
    }

    return AttendanceFormData(
      attendanceEntity: attendanceEntity,
      shopId: shopId,
    );
  }

  @override
  AttendanceDeleteData? buildDeleteData({
    required String? attendanceId,
    required String? shopId,
  }) {
    if (attendanceId == null || shopId == null || shopId.isEmpty) {
      return null;
    }

    return AttendanceDeleteData(
      attendanceId: attendanceId,
      shopId: shopId,
    );
  }
}
