import 'package:measurement/domain/entities/measurement_entity.dart';
import 'package:measurement/view_models/measurement_selection_cubit/measurement_selection_cubit.dart';

extension MeasurementSelectionExtension on MeasurementSelectionCubit {
  MeasurementEntity? get selectedMeasurement {
    final state = this.state;
    return state is MeasurementSelected ? state.measurementEntity : null;
  }
}
