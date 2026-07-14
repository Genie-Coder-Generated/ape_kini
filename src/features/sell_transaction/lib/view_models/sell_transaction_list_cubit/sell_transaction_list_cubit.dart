import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:sell_transaction/domain/entities/sell_transaction_entity.dart';
import 'package:sell_transaction/applications/data/models/sell_transaction_list_query.dart';
import 'package:sell_transaction/sell_transaction.dart';

// ----- SellTransaction List Cubit state ------
part 'sell_transaction_list_state.dart';

// SellTransaction List Cubit
class SellTransactionListCubit extends Cubit<SellTransactionListState> {
  SellTransactionListCubit(
      {required this.shopSelectionCubit,
      required this.branchSelectionCubit,
      required this.getAllSellTransactions})
      : super(SellTransactionListInitial());

  final GetAllSellTransactions getAllSellTransactions;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  // One Time Load SellTransaction List
  Future<void> loadAllSellTransactions() async {
    String? shopId = getShopId();
    String? branchId = getBranchId();
    debugPrint('SellTransactionCubit | loadAllSellTransactions | ');
    getAllSellTransactions.loadFutureData(
      params: SellTransactionListQuery(
        shopId: shopId,
        branchId: branchId,
      ),
      onLoading: () => emit(SellTransactionListLoading()),
      onEmpty: () => emit(SellTransactionListEmpty()),
      onSuccess: (sellTransactionList) => emit(
          SellTransactionListLoaded(sellTransactionList: sellTransactionList)),
      onFailed: (message) =>
          emit(SellTransactionListLoadingFailed(message: message)),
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
