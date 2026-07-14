import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:revenue/domain/entities/revenue_entity.dart';
import 'package:revenue/applications/data/models/revenue_list_query.dart';
import 'package:revenue/revenue.dart';

// ----- Revenue List Cubit state ------
part 'revenue_list_state.dart';

// Revenue List Cubit
class RevenueListCubit extends Cubit<RevenueListState> {
  RevenueListCubit(
      {required this.shopSelectionCubit,
      required this.branchSelectionCubit,
      required this.getAllRevenues})
      : super(RevenueListInitial());

  final GetAllRevenues getAllRevenues;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  // One Time Load Revenue List
  Future<void> loadAllRevenues() async {
    String? shopId = getShopId();
    String? branchId = getBranchId();
    debugPrint('RevenueCubit | loadAllRevenues | ');
    getAllRevenues.loadFutureData(
      params: RevenueListQuery(
        shopId: shopId,
        branchId: branchId,
      ),
      onLoading: () => emit(RevenueListLoading()),
      onEmpty: () => emit(RevenueListEmpty()),
      onSuccess: (revenueList) =>
          emit(RevenueListLoaded(revenueList: revenueList)),
      onFailed: (message) => emit(RevenueListLoadingFailed(message: message)),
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
