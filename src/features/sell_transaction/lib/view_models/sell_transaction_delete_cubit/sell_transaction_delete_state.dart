part of 'sell_transaction_delete_cubit.dart';

class SellTransactionDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const SellTransactionDeleteState(
      {this.formStatus = const InitialFormState()});

  SellTransactionDeleteState copyWith({FormSubmissionState? formStatus}) =>
      SellTransactionDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
