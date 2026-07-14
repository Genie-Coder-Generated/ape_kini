part of 'referral_delete_cubit.dart';

class ReferralDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const ReferralDeleteState({this.formStatus = const InitialFormState()});

  ReferralDeleteState copyWith({FormSubmissionState? formStatus}) =>
      ReferralDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
