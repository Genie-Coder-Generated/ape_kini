part of 'save_attendance_list_cubit.dart';

abstract class SaveAttendanceListState extends Equatable {
  const SaveAttendanceListState();
}

class SaveAttendanceListInitial extends SaveAttendanceListState {
  @override
  List<Object> get props => [];
}

class AttendanceSaving extends SaveAttendanceListState {
  @override
  List<Object?> get props => [];
}

class AttendanceSaved extends SaveAttendanceListState {
  final String? attendanceId;

  const AttendanceSaved({this.attendanceId});
  @override
  List<Object?> get props => [attendanceId];
}

class AttendanceListSaving extends SaveAttendanceListState {
  @override
  List<Object?> get props => [];
}

class AttendanceListSaved extends SaveAttendanceListState {
  @override
  List<Object?> get props => [];
}

class AttendanceSavingFailed extends SaveAttendanceListState {
  final String message;

  const AttendanceSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class AttendanceSubmissionFailed extends SaveAttendanceListState {
  final String message;

  const AttendanceSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
