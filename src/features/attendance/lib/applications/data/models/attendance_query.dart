import 'package:equatable/equatable.dart';

class AttendanceQuery extends Equatable {
  final String? attendanceId;

  final String? shopId;

  const AttendanceQuery({
    this.attendanceId,
    this.shopId,
  });

  @override
  List<Object?> get props => [
        attendanceId,
        shopId,
      ];
}
