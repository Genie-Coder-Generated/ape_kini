part of 'edit_measurement_cubit.dart';

class EditMeasurementState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? measurementId;

  const EditMeasurementState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.measurementId,
  });

  EditMeasurementState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? measurementId,
  }) {
    return EditMeasurementState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      measurementId: measurementId ?? this.measurementId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        measurementId,
      ];
}
