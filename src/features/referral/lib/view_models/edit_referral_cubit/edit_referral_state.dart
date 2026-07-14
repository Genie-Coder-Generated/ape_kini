part of 'edit_referral_cubit.dart';

class EditReferralState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? referralId;

  const EditReferralState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.referralId,
  });

  EditReferralState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? referralId,
  }) {
    return EditReferralState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      referralId: referralId ?? this.referralId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        referralId,
      ];
}
