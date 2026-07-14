part of 'edit_shift_cubit.dart';

class EditShiftState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? shiftId;
  final String? riderId;

  const EditShiftState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.shiftId,
    this.riderId,
  });

  EditShiftState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? shiftId,
    String? riderId,
  }) {
    return EditShiftState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      shiftId: shiftId ?? this.shiftId,
      riderId: riderId ?? this.riderId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        shiftId,
        riderId,
      ];
}
