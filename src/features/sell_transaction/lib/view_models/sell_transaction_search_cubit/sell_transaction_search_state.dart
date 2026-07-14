part of 'sell_transaction_search_cubit.dart';

abstract class SellTransactionSearchState extends Equatable {
  const SellTransactionSearchState();
}

class SellTransactionSearchInitial extends SellTransactionSearchState {
  @override
  List<Object> get props => [];
}

class SellTransactionSearchListLoaded extends SellTransactionSearchState {
  final List<SellTransactionEntity> sellTransactionSearchList;

  const SellTransactionSearchListLoaded(
      {required this.sellTransactionSearchList});

  @override
  List<Object> get props => [sellTransactionSearchList];
}
