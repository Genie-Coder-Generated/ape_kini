part of 'save_sell_transaction_list_cubit.dart';

abstract class SaveSellTransactionListState extends Equatable {
  const SaveSellTransactionListState();
}

class SaveSellTransactionListInitial extends SaveSellTransactionListState {
  @override
  List<Object> get props => [];
}

class SellTransactionSaving extends SaveSellTransactionListState {
  @override
  List<Object?> get props => [];
}

class SellTransactionSaved extends SaveSellTransactionListState {
  final String? sellTransactionId;

  const SellTransactionSaved({this.sellTransactionId});
  @override
  List<Object?> get props => [sellTransactionId];
}

class SellTransactionListSaving extends SaveSellTransactionListState {
  @override
  List<Object?> get props => [];
}

class SellTransactionListSaved extends SaveSellTransactionListState {
  @override
  List<Object?> get props => [];
}

class SellTransactionSavingFailed extends SaveSellTransactionListState {
  final String message;

  const SellTransactionSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class SellTransactionSubmissionFailed extends SaveSellTransactionListState {
  final String message;

  const SellTransactionSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
