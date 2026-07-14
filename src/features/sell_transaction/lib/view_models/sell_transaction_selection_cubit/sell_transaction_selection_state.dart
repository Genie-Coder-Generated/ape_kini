part of 'sell_transaction_selection_cubit.dart';

abstract class SellTransactionSelectionState extends Equatable {
  const SellTransactionSelectionState();
}

class SellTransactionSelectInitial extends SellTransactionSelectionState {
  @override
  List<Object> get props => [];
}

class SellTransactionSelected extends SellTransactionSelectionState {
  final SellTransactionEntity sellTransactionEntity;

  const SellTransactionSelected(this.sellTransactionEntity);

  @override
  List<Object> get props => [sellTransactionEntity];
}

class SellTransactionUnSelect extends SellTransactionSelectionState {
  @override
  List<Object> get props => [];
}
