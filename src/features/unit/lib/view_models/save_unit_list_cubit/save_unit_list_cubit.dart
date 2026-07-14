import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:unit/unit.dart';
import 'package:unit/applications/managers/unit_data_manager.dart';
import 'package:unit/domain/entities/unit_entity.dart';
import 'package:unit/applications/data/models/unit_form_data.dart';

import 'package:measurement/view_models/measurement_selection_cubit/measurement_selection_cubit.dart';

// Unit save list item state
part 'save_unit_list_state.dart';

// Start Unit Save List Item Cubit from here
class SaveUnitListCubit extends Cubit<SaveUnitListState> {
  SaveUnitListCubit({
    required this.unitDataManager,
    required this.measurementSelectionCubit,
  }) : super(SaveUnitListInitial());

  final MeasurementSelectionCubit measurementSelectionCubit;

  final UnitDataManager unitDataManager;

  Future<void> saveUnits({required List<UnitEntity> units}) async {
    emit(UnitListSaving());

    final String? measurementId =
        measurementSelectionCubit.selectedMeasurement?.id;

    if (measurementId == null || measurementId.isEmpty) {
      emit(UnitSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var unitEntity in units) {
      emit(UnitSaving());

      final UnitFormData unitFormData = UnitFormData(
        unitEntity: unitEntity,
        measurementId: measurementId,
      );

      unitDataManager.saveUnitInfo(unitFormData: unitFormData);
    }

    emit(UnitListSaved());
  }
}
