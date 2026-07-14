part of 'payment_transaction_delete_cubit.dart';

class PaymentTransactionDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const PaymentTransactionDeleteState(
      {this.formStatus = const InitialFormState()});

  PaymentTransactionDeleteState copyWith({FormSubmissionState? formStatus}) =>
      PaymentTransactionDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
