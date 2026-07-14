import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:attendance/domain/entities/attendance_entity.dart';
import 'package:attendance/applications/data/models/attendance_list_query.dart';
import 'package:attendance/attendance.dart';

// ----- Attendance List Cubit state ------
part 'attendance_list_state.dart';

// Attendance List Cubit
class AttendanceListCubit extends Cubit<AttendanceListState> {
  AttendanceListCubit(
      {required this.shopSelectionCubit, required this.getAllAttendances})
      : super(AttendanceListInitial());

  final GetAllAttendances getAllAttendances;

  final ShopSelectionCubit shopSelectionCubit;

  // One Time Load Attendance List
  Future<void> loadAllAttendances() async {
    String? shopId = getShopId();
    debugPrint('AttendanceCubit | loadAllAttendances | ');
    getAllAttendances.loadFutureData(
      params: AttendanceListQuery(
        shopId: shopId,
      ),
      onLoading: () => emit(AttendanceListLoading()),
      onEmpty: () => emit(AttendanceListEmpty()),
      onSuccess: (attendanceList) =>
          emit(AttendanceListLoaded(attendanceList: attendanceList)),
      onFailed: (message) =>
          emit(AttendanceListLoadingFailed(message: message)),
    );
  }

  // Uses Selection Cubit to get Selected ID

  String? getShopId() {
    if (shopSelectionCubit.state is ShopSelected) {
      return (shopSelectionCubit.state as ShopSelected).shopEntity.id;
    }
    return null;
  }
}
