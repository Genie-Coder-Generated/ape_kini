part of 'edit_unit_cubit.dart';

class EditUnitState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? unitId;
  final String? measurementId;

  const EditUnitState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.unitId,
    this.measurementId,
  });

  EditUnitState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? unitId,
    String? measurementId,
  }) {
    return EditUnitState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      unitId: unitId ?? this.unitId,
      measurementId: measurementId ?? this.measurementId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        unitId,
        measurementId,
      ];
}
