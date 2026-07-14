part of 're_payment_delete_cubit.dart';

class RePaymentDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const RePaymentDeleteState({this.formStatus = const InitialFormState()});

  RePaymentDeleteState copyWith({FormSubmissionState? formStatus}) =>
      RePaymentDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
