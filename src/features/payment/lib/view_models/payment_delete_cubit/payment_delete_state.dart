part of 'payment_delete_cubit.dart';

class PaymentDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const PaymentDeleteState({this.formStatus = const InitialFormState()});

  PaymentDeleteState copyWith({FormSubmissionState? formStatus}) =>
      PaymentDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
