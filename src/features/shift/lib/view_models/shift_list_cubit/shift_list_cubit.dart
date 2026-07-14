import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:shift/domain/entities/shift_entity.dart';
import 'package:shift/applications/data/models/shift_list_query.dart';
import 'package:shift/shift.dart';

// ----- Shift List Cubit state ------
part 'shift_list_state.dart';

// Shift List Cubit
class ShiftListCubit extends Cubit<ShiftListState> {
  ShiftListCubit(
      {required this.riderSelectionCubit, required this.getStreamAllShifts})
      : super(ShiftListInitial());

  final GetStreamAllShifts getStreamAllShifts;

  final RiderSelectionCubit riderSelectionCubit;

  // -------- Load Stream Shift List --------
  void loadAllShifts() {
    String? riderId = getRiderId();
    debugPrint('ShiftCubit | loadAllShifts | ');
    getStreamAllShifts.loadStreamData(
      params: ShiftListQuery(
        riderId: riderId,
      ),
      onLoading: () => emit(ShiftListLoading()),
      onEmpty: () => emit(ShiftListEmpty()),
      onSuccess: (shiftList) => emit(ShiftListLoaded(shiftList: shiftList)),
      onFailed: (message) => emit(ShiftListLoadingFailed(message: message)),
    );
  }

  // Uses Selection Cubit to get Selected ID

  String? getRiderId() {
    if (riderSelectionCubit.state is RiderSelected) {
      return (riderSelectionCubit.state as RiderSelected).riderEntity.id;
    }
    return null;
  }
}
