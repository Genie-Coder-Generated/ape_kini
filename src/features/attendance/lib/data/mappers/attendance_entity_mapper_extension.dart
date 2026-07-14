import 'package:attendance/data/models/attendance_model.dart';
import 'package:attendance/domain/entities/attendance_entity.dart';

extension AttendanceModelToEntity on AttendanceModel {
  AttendanceEntity toEntity() {
    return AttendanceEntity(
        id: id,
        workingHours: workingHours,
        createdAt: createdAt,
        date: date,
        checkIn: checkIn,
        checkOut: checkOut,
        attendanceStatus: attendanceStatus);
  }
}

extension AttendanceEntityToModel on AttendanceEntity {
  AttendanceModel toModel() {
    return AttendanceModel(
        id: id,
        workingHours: workingHours,
        createdAt: createdAt,
        date: date,
        checkIn: checkIn,
        checkOut: checkOut,
        attendanceStatus: attendanceStatus);
  }
}
