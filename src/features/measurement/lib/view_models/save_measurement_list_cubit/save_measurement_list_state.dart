part of 'save_measurement_list_cubit.dart';

abstract class SaveMeasurementListState extends Equatable {
  const SaveMeasurementListState();
}

class SaveMeasurementListInitial extends SaveMeasurementListState {
  @override
  List<Object> get props => [];
}

class MeasurementSaving extends SaveMeasurementListState {
  @override
  List<Object?> get props => [];
}

class MeasurementSaved extends SaveMeasurementListState {
  final String? measurementId;

  const MeasurementSaved({this.measurementId});
  @override
  List<Object?> get props => [measurementId];
}

class MeasurementListSaving extends SaveMeasurementListState {
  @override
  List<Object?> get props => [];
}

class MeasurementListSaved extends SaveMeasurementListState {
  @override
  List<Object?> get props => [];
}

class MeasurementSavingFailed extends SaveMeasurementListState {
  final String message;

  const MeasurementSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class MeasurementSubmissionFailed extends SaveMeasurementListState {
  final String message;

  const MeasurementSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
