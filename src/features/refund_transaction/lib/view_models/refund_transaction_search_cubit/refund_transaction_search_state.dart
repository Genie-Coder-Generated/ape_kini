part of 'refund_transaction_search_cubit.dart';

abstract class RefundTransactionSearchState extends Equatable {
  const RefundTransactionSearchState();
}

class RefundTransactionSearchInitial extends RefundTransactionSearchState {
  @override
  List<Object> get props => [];
}

class RefundTransactionSearchListLoaded extends RefundTransactionSearchState {
  final List<RefundTransactionEntity> refundTransactionSearchList;

  const RefundTransactionSearchListLoaded(
      {required this.refundTransactionSearchList});

  @override
  List<Object> get props => [refundTransactionSearchList];
}
