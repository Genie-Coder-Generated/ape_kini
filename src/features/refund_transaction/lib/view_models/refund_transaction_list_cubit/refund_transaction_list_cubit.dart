import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:refund_transaction/domain/entities/refund_transaction_entity.dart';
import 'package:refund_transaction/applications/data/models/refund_transaction_list_query.dart';
import 'package:refund_transaction/refund_transaction.dart';

// ----- RefundTransaction List Cubit state ------
part 'refund_transaction_list_state.dart';

// RefundTransaction List Cubit
class RefundTransactionListCubit extends Cubit<RefundTransactionListState> {
  RefundTransactionListCubit(
      {required this.shopSelectionCubit,
      required this.branchSelectionCubit,
      required this.getAllRefundTransactions})
      : super(RefundTransactionListInitial());

  final GetAllRefundTransactions getAllRefundTransactions;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  // One Time Load RefundTransaction List
  Future<void> loadAllRefundTransactions() async {
    String? shopId = getShopId();
    String? branchId = getBranchId();
    debugPrint('RefundTransactionCubit | loadAllRefundTransactions | ');
    getAllRefundTransactions.loadFutureData(
      params: RefundTransactionListQuery(
        shopId: shopId,
        branchId: branchId,
      ),
      onLoading: () => emit(RefundTransactionListLoading()),
      onEmpty: () => emit(RefundTransactionListEmpty()),
      onSuccess: (refundTransactionList) => emit(RefundTransactionListLoaded(
          refundTransactionList: refundTransactionList)),
      onFailed: (message) =>
          emit(RefundTransactionListLoadingFailed(message: message)),
    );
  }

  // Uses Selection Cubit to get Selected ID

  String? getShopId() {
    if (shopSelectionCubit.state is ShopSelected) {
      return (shopSelectionCubit.state as ShopSelected).shopEntity.id;
    }
    return null;
  }

  String? getBranchId() {
    if (branchSelectionCubit.state is BranchSelected) {
      return (branchSelectionCubit.state as BranchSelected).branchEntity.id;
    }
    return null;
  }
}
