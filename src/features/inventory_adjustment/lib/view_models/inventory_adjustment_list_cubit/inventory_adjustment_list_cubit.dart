import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:inventory_adjustment/domain/entities/inventory_adjustment_entity.dart';
import 'package:inventory_adjustment/applications/data/models/inventory_adjustment_list_query.dart';
import 'package:inventory_adjustment/inventory_adjustment.dart';

// ----- InventoryAdjustment List Cubit state ------
part 'inventory_adjustment_list_state.dart';

// InventoryAdjustment List Cubit
class InventoryAdjustmentListCubit extends Cubit<InventoryAdjustmentListState> {
  InventoryAdjustmentListCubit(
      {required this.shopSelectionCubit,
      required this.getStreamAllInventoryAdjustments})
      : super(InventoryAdjustmentListInitial());

  final GetStreamAllInventoryAdjustments getStreamAllInventoryAdjustments;

  final ShopSelectionCubit shopSelectionCubit;

  // -------- Load Stream InventoryAdjustment List --------
  void loadAllInventoryAdjustments() {
    String? shopId = getShopId();
    debugPrint('InventoryAdjustmentCubit | loadAllInventoryAdjustments | ');
    getStreamAllInventoryAdjustments.loadStreamData(
      params: InventoryAdjustmentListQuery(
        shopId: shopId,
      ),
      onLoading: () => emit(InventoryAdjustmentListLoading()),
      onEmpty: () => emit(InventoryAdjustmentListEmpty()),
      onSuccess: (inventoryAdjustmentList) => emit(
          InventoryAdjustmentListLoaded(
              inventoryAdjustmentList: inventoryAdjustmentList)),
      onFailed: (message) =>
          emit(InventoryAdjustmentListLoadingFailed(message: message)),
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
