part of 'payment_transaction_selection_cubit.dart';

abstract class PaymentTransactionSelectionState extends Equatable {
  const PaymentTransactionSelectionState();
}

class PaymentTransactionSelectInitial extends PaymentTransactionSelectionState {
  @override
  List<Object> get props => [];
}

class PaymentTransactionSelected extends PaymentTransactionSelectionState {
  final PaymentTransactionEntity paymentTransactionEntity;

  const PaymentTransactionSelected(this.paymentTransactionEntity);

  @override
  List<Object> get props => [paymentTransactionEntity];
}

class PaymentTransactionUnSelect extends PaymentTransactionSelectionState {
  @override
  List<Object> get props => [];
}
