import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:inventory/domain/entities/inventory_entity.dart';
import 'package:inventory/applications/data/models/inventory_list_query.dart';
import 'package:inventory/inventory.dart';

// ----- Inventory List Cubit state ------
part 'inventory_list_state.dart';

// Inventory List Cubit
class InventoryListCubit extends Cubit<InventoryListState> {
  InventoryListCubit(
      {required this.shopSelectionCubit,
      required this.branchSelectionCubit,
      required this.getStreamAllInventories})
      : super(InventoryListInitial());

  final GetStreamAllInventories getStreamAllInventories;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  // -------- Load Stream Inventory List --------
  void loadAllInventories() {
    String? shopId = getShopId();
    String? branchId = getBranchId();
    debugPrint('InventoryCubit | loadAllInventories | ');
    getStreamAllInventories.loadStreamData(
      params: InventoryListQuery(
        shopId: shopId,
        branchId: branchId,
      ),
      onLoading: () => emit(InventoryListLoading()),
      onEmpty: () => emit(InventoryListEmpty()),
      onSuccess: (inventoryList) =>
          emit(InventoryListLoaded(inventoryList: inventoryList)),
      onFailed: (message) => emit(InventoryListLoadingFailed(message: message)),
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
