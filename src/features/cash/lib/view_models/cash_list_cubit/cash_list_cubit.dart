import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:cash/domain/entities/cash_entity.dart';
import 'package:cash/applications/data/models/cash_list_query.dart';
import 'package:cash/cash.dart';

// ----- Cash List Cubit state ------
part 'cash_list_state.dart';

// Cash List Cubit
class CashListCubit extends Cubit<CashListState> {
  CashListCubit(
      {required this.shopSelectionCubit,
      required this.branchSelectionCubit,
      required this.getStreamAllCashs})
      : super(CashListInitial());

  final GetStreamAllCashs getStreamAllCashs;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  // -------- Load Stream Cash List --------
  void loadAllCashs() {
    String? shopId = getShopId();
    String? branchId = getBranchId();
    debugPrint('CashCubit | loadAllCashs | ');
    getStreamAllCashs.loadStreamData(
      params: CashListQuery(
        shopId: shopId,
        branchId: branchId,
      ),
      onLoading: () => emit(CashListLoading()),
      onEmpty: () => emit(CashListEmpty()),
      onSuccess: (cashList) => emit(CashListLoaded(cashList: cashList)),
      onFailed: (message) => emit(CashListLoadingFailed(message: message)),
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
