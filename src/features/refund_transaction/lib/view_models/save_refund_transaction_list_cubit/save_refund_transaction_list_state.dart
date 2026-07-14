part of 'save_refund_transaction_list_cubit.dart';

abstract class SaveRefundTransactionListState extends Equatable {
  const SaveRefundTransactionListState();
}

class SaveRefundTransactionListInitial extends SaveRefundTransactionListState {
  @override
  List<Object> get props => [];
}

class RefundTransactionSaving extends SaveRefundTransactionListState {
  @override
  List<Object?> get props => [];
}

class RefundTransactionSaved extends SaveRefundTransactionListState {
  final String? refundTransactionId;

  const RefundTransactionSaved({this.refundTransactionId});
  @override
  List<Object?> get props => [refundTransactionId];
}

class RefundTransactionListSaving extends SaveRefundTransactionListState {
  @override
  List<Object?> get props => [];
}

class RefundTransactionListSaved extends SaveRefundTransactionListState {
  @override
  List<Object?> get props => [];
}

class RefundTransactionSavingFailed extends SaveRefundTransactionListState {
  final String message;

  const RefundTransactionSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class RefundTransactionSubmissionFailed extends SaveRefundTransactionListState {
  final String message;

  const RefundTransactionSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
