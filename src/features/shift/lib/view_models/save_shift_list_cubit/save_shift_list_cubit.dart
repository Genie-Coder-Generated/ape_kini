import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:shift/shift.dart';
import 'package:shift/applications/managers/shift_data_manager.dart';
import 'package:shift/domain/entities/shift_entity.dart';
import 'package:shift/applications/data/models/shift_form_data.dart';

import 'package:rider/view_models/rider_selection_cubit/rider_selection_cubit.dart';

// Shift save list item state
part 'save_shift_list_state.dart';

// Start Shift Save List Item Cubit from here
class SaveShiftListCubit extends Cubit<SaveShiftListState> {
  SaveShiftListCubit({
    required this.shiftDataManager,
    required this.riderSelectionCubit,
  }) : super(SaveShiftListInitial());

  final RiderSelectionCubit riderSelectionCubit;

  final ShiftDataManager shiftDataManager;

  Future<void> saveShifts({required List<ShiftEntity> shifts}) async {
    emit(ShiftListSaving());

    final String? riderId = riderSelectionCubit.selectedRider?.id;

    if (riderId == null || riderId.isEmpty) {
      emit(ShiftSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var shiftEntity in shifts) {
      emit(ShiftSaving());

      final ShiftFormData shiftFormData = ShiftFormData(
        shiftEntity: shiftEntity,
        riderId: riderId,
      );

      shiftDataManager.saveShiftInfo(shiftFormData: shiftFormData);
    }

    emit(ShiftListSaved());
  }
}
