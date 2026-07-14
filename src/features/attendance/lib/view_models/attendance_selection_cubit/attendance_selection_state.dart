part of 'attendance_selection_cubit.dart';

abstract class AttendanceSelectionState extends Equatable {
  const AttendanceSelectionState();
}

class AttendanceSelectInitial extends AttendanceSelectionState {
  @override
  List<Object> get props => [];
}

class AttendanceSelected extends AttendanceSelectionState {
  final AttendanceEntity attendanceEntity;

  const AttendanceSelected(this.attendanceEntity);

  @override
  List<Object> get props => [attendanceEntity];
}

class AttendanceUnSelect extends AttendanceSelectionState {
  @override
  List<Object> get props => [];
}
