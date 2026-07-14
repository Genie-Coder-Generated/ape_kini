part of 'refund_transaction_list_cubit.dart';

abstract class RefundTransactionListState extends Equatable {
  const RefundTransactionListState();
}

class RefundTransactionListInitial extends RefundTransactionListState {
  @override
  List<Object> get props => [];
}

class RefundTransactionListLoading extends RefundTransactionListState {
  @override
  List<Object?> get props => [];
}

class RefundTransactionListEmpty extends RefundTransactionListState {
  @override
  List<Object> get props => [];
}

class RefundTransactionListLoaded extends RefundTransactionListState {
  final List<RefundTransactionEntity> refundTransactionList;

  const RefundTransactionListLoaded({required this.refundTransactionList});

  @override
  List<Object> get props => [refundTransactionList];
}

class RefundTransactionListLoadingFailed extends RefundTransactionListState {
  final String message;

  const RefundTransactionListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
