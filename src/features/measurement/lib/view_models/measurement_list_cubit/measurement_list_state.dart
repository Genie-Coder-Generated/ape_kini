part of 'measurement_list_cubit.dart';

abstract class MeasurementListState extends Equatable {
  const MeasurementListState();
}

class MeasurementListInitial extends MeasurementListState {
  @override
  List<Object> get props => [];
}

class MeasurementListLoading extends MeasurementListState {
  @override
  List<Object?> get props => [];
}

class MeasurementListEmpty extends MeasurementListState {
  @override
  List<Object> get props => [];
}

class MeasurementListLoaded extends MeasurementListState {
  final List<MeasurementEntity> measurementList;

  const MeasurementListLoaded({required this.measurementList});

  @override
  List<Object> get props => [measurementList];
}

class MeasurementListLoadingFailed extends MeasurementListState {
  final String message;

  const MeasurementListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
