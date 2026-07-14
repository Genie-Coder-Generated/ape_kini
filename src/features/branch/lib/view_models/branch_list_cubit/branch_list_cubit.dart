import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:branch/domain/entities/branch_entity.dart';
import 'package:branch/applications/data/models/branch_list_query.dart';
import 'package:branch/branch.dart';

// ----- Branch List Cubit state ------
part 'branch_list_state.dart';

// Branch List Cubit
class BranchListCubit extends Cubit<BranchListState> {
  BranchListCubit(
      {required this.shopSelectionCubit, required this.getStreamAllBranchs})
      : super(BranchListInitial());

  final GetStreamAllBranchs getStreamAllBranchs;

  final ShopSelectionCubit shopSelectionCubit;

  // -------- Load Stream Branch List --------
  void loadAllBranchs() {
    String? shopId = getShopId();
    debugPrint('BranchCubit | loadAllBranchs | ');
    getStreamAllBranchs.loadStreamData(
      params: BranchListQuery(
        shopId: shopId,
      ),
      onLoading: () => emit(BranchListLoading()),
      onEmpty: () => emit(BranchListEmpty()),
      onSuccess: (branchList) => emit(BranchListLoaded(branchList: branchList)),
      onFailed: (message) => emit(BranchListLoadingFailed(message: message)),
    );
  }

  // Uses Selection Cubit to get Selected ID

  String? getShopId() {
    if (shopSelectionCubit.state is ShopSelected) {
      return (shopSelectionCubit.state as ShopSelected).shopEntity.id;
    }
    return null;
  }
}
