part of 'save_payment_transaction_list_cubit.dart';

abstract class SavePaymentTransactionListState extends Equatable {
  const SavePaymentTransactionListState();
}

class SavePaymentTransactionListInitial
    extends SavePaymentTransactionListState {
  @override
  List<Object> get props => [];
}

class PaymentTransactionSaving extends SavePaymentTransactionListState {
  @override
  List<Object?> get props => [];
}

class PaymentTransactionSaved extends SavePaymentTransactionListState {
  final String? paymentTransactionId;

  const PaymentTransactionSaved({this.paymentTransactionId});
  @override
  List<Object?> get props => [paymentTransactionId];
}

class PaymentTransactionListSaving extends SavePaymentTransactionListState {
  @override
  List<Object?> get props => [];
}

class PaymentTransactionListSaved extends SavePaymentTransactionListState {
  @override
  List<Object?> get props => [];
}

class PaymentTransactionSavingFailed extends SavePaymentTransactionListState {
  final String message;

  const PaymentTransactionSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class PaymentTransactionSubmissionFailed
    extends SavePaymentTransactionListState {
  final String message;

  const PaymentTransactionSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
