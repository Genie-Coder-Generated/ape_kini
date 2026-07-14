part of 'payment_transaction_list_cubit.dart';

abstract class PaymentTransactionListState extends Equatable {
  const PaymentTransactionListState();
}

class PaymentTransactionListInitial extends PaymentTransactionListState {
  @override
  List<Object> get props => [];
}

class PaymentTransactionListLoading extends PaymentTransactionListState {
  @override
  List<Object?> get props => [];
}

class PaymentTransactionListEmpty extends PaymentTransactionListState {
  @override
  List<Object> get props => [];
}

class PaymentTransactionListLoaded extends PaymentTransactionListState {
  final List<PaymentTransactionEntity> paymentTransactionList;

  const PaymentTransactionListLoaded({required this.paymentTransactionList});

  @override
  List<Object> get props => [paymentTransactionList];
}

class PaymentTransactionListLoadingFailed extends PaymentTransactionListState {
  final String message;

  const PaymentTransactionListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
