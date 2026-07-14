import 'package:attendance/domain/entities/attendance_entity.dart';
import 'package:attendance/view_models/attendance_selection_cubit/attendance_selection_cubit.dart';

extension AttendanceSelectionExtension on AttendanceSelectionCubit {
  AttendanceEntity? get selectedAttendance {
    final state = this.state;
    return state is AttendanceSelected ? state.attendanceEntity : null;
  }
}
