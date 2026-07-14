part of 'sell_transaction_list_cubit.dart';

abstract class SellTransactionListState extends Equatable {
  const SellTransactionListState();
}

class SellTransactionListInitial extends SellTransactionListState {
  @override
  List<Object> get props => [];
}

class SellTransactionListLoading extends SellTransactionListState {
  @override
  List<Object?> get props => [];
}

class SellTransactionListEmpty extends SellTransactionListState {
  @override
  List<Object> get props => [];
}

class SellTransactionListLoaded extends SellTransactionListState {
  final List<SellTransactionEntity> sellTransactionList;

  const SellTransactionListLoaded({required this.sellTransactionList});

  @override
  List<Object> get props => [sellTransactionList];
}

class SellTransactionListLoadingFailed extends SellTransactionListState {
  final String message;

  const SellTransactionListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
