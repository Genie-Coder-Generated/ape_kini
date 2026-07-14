import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:inventory_adjustment/domain/entities/inventory_adjustment_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:inventory_adjustment/constants/inventory_adjustment_router_path_const.dart';

// InventoryAdjustment selection state class
part 'inventory_adjustment_selection_state.dart';

// Start InventoryAdjustment Selection Cubit from here
class InventoryAdjustmentSelectionCubit
    extends Cubit<InventoryAdjustmentSelectionState> implements Disposable {
  InventoryAdjustmentSelectionCubit()
      : super(InventoryAdjustmentSelectInitial());

  void selectInventoryAdjustment(
      {required InventoryAdjustmentEntity inventoryAdjustmentEntity}) {
    debugPrint(
        'SelectInventoryAdjustmentCubit | selectInventoryAdjustment | ${inventoryAdjustmentEntity.toString()}');
    emit(InventoryAdjustmentSelected(inventoryAdjustmentEntity));
  }

  void unSelectInventoryAdjustment() => emit(InventoryAdjustmentUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
