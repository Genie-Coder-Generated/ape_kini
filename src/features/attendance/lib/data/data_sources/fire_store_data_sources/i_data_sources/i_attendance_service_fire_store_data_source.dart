import 'package:attendance/data/models/attendance_model.dart';
import 'package:attendance/domain/entities/attendance_entity.dart';

abstract class IAttendanceServiceFireStoreDataSource {
  Future<String?> saveAttendance({
    required AttendanceModel attendance,
    required String shopId,
    required String userId,
  });

  Future<bool> updateAttendance({
    required AttendanceModel attendance,
    required String shopId,
    required String userId,
  });

  Future<bool> deleteAttendance({
    required String attendanceId,
    required String shopId,
    required String userId,
  });

  Future<AttendanceEntity?> getAttendance({
    required String attendanceId,
    required String shopId,
    required String userId,
  });

  Future<List<AttendanceEntity>?> getAllAttendances({
    required String shopId,
    required String userId,
  });
}
