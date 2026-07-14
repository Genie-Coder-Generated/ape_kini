import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:measurement/measurement.dart';
import 'package:measurement/applications/managers/measurement_data_manager.dart';
import 'package:measurement/domain/entities/measurement_entity.dart';
import 'package:measurement/applications/data/models/measurement_form_data.dart';

// Measurement save list item state
part 'save_measurement_list_state.dart';

// Start Measurement Save List Item Cubit from here
class SaveMeasurementListCubit extends Cubit<SaveMeasurementListState> {
  SaveMeasurementListCubit({
    required this.measurementDataManager,
  }) : super(SaveMeasurementListInitial());

  final MeasurementDataManager measurementDataManager;

  Future<void> saveMeasurements(
      {required List<MeasurementEntity> measurements}) async {
    emit(MeasurementListSaving());

    for (var measurementEntity in measurements) {
      emit(MeasurementSaving());

      final MeasurementFormData measurementFormData = MeasurementFormData(
        measurementEntity: measurementEntity,
      );

      measurementDataManager.saveMeasurementInfo(
          measurementFormData: measurementFormData);
    }

    emit(MeasurementListSaved());
  }
}
