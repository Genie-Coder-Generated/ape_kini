part of 'refund_transaction_selection_cubit.dart';

abstract class RefundTransactionSelectionState extends Equatable {
  const RefundTransactionSelectionState();
}

class RefundTransactionSelectInitial extends RefundTransactionSelectionState {
  @override
  List<Object> get props => [];
}

class RefundTransactionSelected extends RefundTransactionSelectionState {
  final RefundTransactionEntity refundTransactionEntity;

  const RefundTransactionSelected(this.refundTransactionEntity);

  @override
  List<Object> get props => [refundTransactionEntity];
}

class RefundTransactionUnSelect extends RefundTransactionSelectionState {
  @override
  List<Object> get props => [];
}
