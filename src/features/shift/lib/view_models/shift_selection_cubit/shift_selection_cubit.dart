import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:shift/domain/entities/shift_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:shift/constants/shift_router_path_const.dart';

// Shift selection state class
part 'shift_selection_state.dart';

// Start Shift Selection Cubit from here
class ShiftSelectionCubit extends Cubit<ShiftSelectionState>
    implements Disposable {
  ShiftSelectionCubit() : super(ShiftSelectInitial());

  void selectShift({required ShiftEntity shiftEntity}) {
    debugPrint('SelectShiftCubit | selectShift | ${shiftEntity.toString()}');
    emit(ShiftSelected(shiftEntity));
  }

  void unSelectShift() => emit(ShiftUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
