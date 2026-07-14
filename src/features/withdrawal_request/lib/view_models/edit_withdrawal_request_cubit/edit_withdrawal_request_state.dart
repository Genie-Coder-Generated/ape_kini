part of 'edit_withdrawal_request_cubit.dart';

class EditWithdrawalRequestState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? withdrawalRequestId;

  const EditWithdrawalRequestState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.withdrawalRequestId,
  });

  EditWithdrawalRequestState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? withdrawalRequestId,
  }) {
    return EditWithdrawalRequestState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      withdrawalRequestId: withdrawalRequestId ?? this.withdrawalRequestId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        withdrawalRequestId,
      ];
}
