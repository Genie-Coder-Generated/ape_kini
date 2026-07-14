part of 'refund_transaction_delete_cubit.dart';

class RefundTransactionDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const RefundTransactionDeleteState(
      {this.formStatus = const InitialFormState()});

  RefundTransactionDeleteState copyWith({FormSubmissionState? formStatus}) =>
      RefundTransactionDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
