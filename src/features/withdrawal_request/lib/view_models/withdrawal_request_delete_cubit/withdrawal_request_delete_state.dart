part of 'withdrawal_request_delete_cubit.dart';

class WithdrawalRequestDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const WithdrawalRequestDeleteState(
      {this.formStatus = const InitialFormState()});

  WithdrawalRequestDeleteState copyWith({FormSubmissionState? formStatus}) =>
      WithdrawalRequestDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
