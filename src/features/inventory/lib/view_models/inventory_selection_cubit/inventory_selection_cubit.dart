import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:inventory/domain/entities/inventory_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:inventory/constants/inventory_router_path_const.dart';

// Inventory selection state class
part 'inventory_selection_state.dart';

// Start Inventory Selection Cubit from here
class InventorySelectionCubit extends Cubit<InventorySelectionState>
    implements Disposable {
  InventorySelectionCubit() : super(InventorySelectInitial());

  void selectInventory({required InventoryEntity inventoryEntity}) {
    debugPrint(
        'SelectInventoryCubit | selectInventory | ${inventoryEntity.toString()}');
    emit(InventorySelected(inventoryEntity));
  }

  void unSelectInventory() => emit(InventoryUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
