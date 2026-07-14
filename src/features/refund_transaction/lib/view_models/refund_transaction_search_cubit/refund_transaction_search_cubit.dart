import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:refund_transaction/refund_transaction.dart';
import 'package:refund_transaction/utils/search_refund_transactions.dart';

part 'refund_transaction_search_state.dart';

class RefundTransactionSearchCubit extends Cubit<RefundTransactionSearchState> {
  RefundTransactionSearchCubit({required this.refundTransactionListCubit})
      : super(RefundTransactionSearchInitial());

  final RefundTransactionListCubit refundTransactionListCubit;

  Future<void> filterRefundTransactions(final String? txt) async {
    final String? query = txt?.trim();
    debugPrint(
        'RefundTransactionSearchCubit | filterRefundTransactions | query: $query');

    // Check if the RefundTransaction list is available in the RefundTransactionListLoaded state
    if (refundTransactionListCubit.state is RefundTransactionListLoaded) {
      final List<RefundTransactionEntity> allRefundTransactions =
          (refundTransactionListCubit.state as RefundTransactionListLoaded)
              .refundTransactionList;

      // Perform the search
      final refundTransactionSearchList = searchRefundTransactions(
          allRefundTransactions: allRefundTransactions, query: query);

      emit(RefundTransactionSearchListLoaded(
          refundTransactionSearchList: refundTransactionSearchList));
    }
  }
}
