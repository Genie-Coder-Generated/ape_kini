import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:sell_transaction/sell_transaction.dart';
import 'package:sell_transaction/utils/search_sell_transactions.dart';

part 'sell_transaction_search_state.dart';

class SellTransactionSearchCubit extends Cubit<SellTransactionSearchState> {
  SellTransactionSearchCubit({required this.sellTransactionListCubit})
      : super(SellTransactionSearchInitial());

  final SellTransactionListCubit sellTransactionListCubit;

  Future<void> filterSellTransactions(final String? txt) async {
    final String? query = txt?.trim();
    debugPrint(
        'SellTransactionSearchCubit | filterSellTransactions | query: $query');

    // Check if the SellTransaction list is available in the SellTransactionListLoaded state
    if (sellTransactionListCubit.state is SellTransactionListLoaded) {
      final List<SellTransactionEntity> allSellTransactions =
          (sellTransactionListCubit.state as SellTransactionListLoaded)
              .sellTransactionList;

      // Perform the search
      final sellTransactionSearchList = searchSellTransactions(
          allSellTransactions: allSellTransactions, query: query);

      emit(SellTransactionSearchListLoaded(
          sellTransactionSearchList: sellTransactionSearchList));
    }
  }
}
