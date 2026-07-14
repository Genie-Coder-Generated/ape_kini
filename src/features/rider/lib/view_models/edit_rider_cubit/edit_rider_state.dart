part of 'edit_rider_cubit.dart';

class EditRiderState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? riderId;

  const EditRiderState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.riderId,
  });

  EditRiderState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? riderId,
  }) {
    return EditRiderState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      riderId: riderId ?? this.riderId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        riderId,
      ];
}
