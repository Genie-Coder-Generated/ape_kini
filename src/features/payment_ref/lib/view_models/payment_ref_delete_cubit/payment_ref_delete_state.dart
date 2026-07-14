part of 'payment_ref_delete_cubit.dart';

class PaymentRefDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const PaymentRefDeleteState({this.formStatus = const InitialFormState()});

  PaymentRefDeleteState copyWith({FormSubmissionState? formStatus}) =>
      PaymentRefDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
