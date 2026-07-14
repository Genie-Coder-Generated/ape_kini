import 'package:equatable/equatable.dart';
import 'package:attendance/domain/entities/attendance_entity.dart';

class AttendanceFormData extends Equatable {
  final AttendanceEntity attendanceEntity;

  final String shopId;

  const AttendanceFormData({
    required this.attendanceEntity,
    required this.shopId,
  });

  @override
  List<Object?> get props => [
        attendanceEntity,
        shopId,
      ];
}
