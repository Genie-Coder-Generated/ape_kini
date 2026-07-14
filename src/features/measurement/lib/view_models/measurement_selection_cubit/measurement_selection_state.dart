part of 'measurement_selection_cubit.dart';

abstract class MeasurementSelectionState extends Equatable {
  const MeasurementSelectionState();
}

class MeasurementSelectInitial extends MeasurementSelectionState {
  @override
  List<Object> get props => [];
}

class MeasurementSelected extends MeasurementSelectionState {
  final MeasurementEntity measurementEntity;

  const MeasurementSelected(this.measurementEntity);

  @override
  List<Object> get props => [measurementEntity];
}

class MeasurementUnSelect extends MeasurementSelectionState {
  @override
  List<Object> get props => [];
}
