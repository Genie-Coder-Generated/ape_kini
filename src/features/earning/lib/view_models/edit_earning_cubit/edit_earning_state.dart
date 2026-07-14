part of 'edit_earning_cubit.dart';

class EditEarningState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? earningId;
  final String? riderId;

  const EditEarningState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.earningId,
    this.riderId,
  });

  EditEarningState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? earningId,
    String? riderId,
  }) {
    return EditEarningState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      earningId: earningId ?? this.earningId,
      riderId: riderId ?? this.riderId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        earningId,
        riderId,
      ];
}
