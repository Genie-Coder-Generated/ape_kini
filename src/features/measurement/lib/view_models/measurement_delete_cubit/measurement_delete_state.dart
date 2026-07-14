part of 'measurement_delete_cubit.dart';

class MeasurementDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const MeasurementDeleteState({this.formStatus = const InitialFormState()});

  MeasurementDeleteState copyWith({FormSubmissionState? formStatus}) =>
      MeasurementDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
