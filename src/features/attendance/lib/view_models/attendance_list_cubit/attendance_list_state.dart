part of 'attendance_list_cubit.dart';

abstract class AttendanceListState extends Equatable {
  const AttendanceListState();
}

class AttendanceListInitial extends AttendanceListState {
  @override
  List<Object> get props => [];
}

class AttendanceListLoading extends AttendanceListState {
  @override
  List<Object?> get props => [];
}

class AttendanceListEmpty extends AttendanceListState {
  @override
  List<Object> get props => [];
}

class AttendanceListLoaded extends AttendanceListState {
  final List<AttendanceEntity> attendanceList;

  const AttendanceListLoaded({required this.attendanceList});

  @override
  List<Object> get props => [attendanceList];
}

class AttendanceListLoadingFailed extends AttendanceListState {
  final String message;

  const AttendanceListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
