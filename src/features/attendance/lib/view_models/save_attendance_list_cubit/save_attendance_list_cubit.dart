import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:attendance/attendance.dart';
import 'package:attendance/applications/managers/attendance_data_manager.dart';
import 'package:attendance/domain/entities/attendance_entity.dart';
import 'package:attendance/applications/data/models/attendance_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

// Attendance save list item state
part 'save_attendance_list_state.dart';

// Start Attendance Save List Item Cubit from here
class SaveAttendanceListCubit extends Cubit<SaveAttendanceListState> {
  SaveAttendanceListCubit({
    required this.attendanceDataManager,
    required this.shopSelectionCubit,
  }) : super(SaveAttendanceListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final AttendanceDataManager attendanceDataManager;

  Future<void> saveAttendances(
      {required List<AttendanceEntity> attendances}) async {
    emit(AttendanceListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;

    if (shopId == null || shopId.isEmpty) {
      emit(AttendanceSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var attendanceEntity in attendances) {
      emit(AttendanceSaving());

      final AttendanceFormData attendanceFormData = AttendanceFormData(
        attendanceEntity: attendanceEntity,
        shopId: shopId,
      );

      attendanceDataManager.saveAttendanceInfo(
          attendanceFormData: attendanceFormData);
    }

    emit(AttendanceListSaved());
  }
}
