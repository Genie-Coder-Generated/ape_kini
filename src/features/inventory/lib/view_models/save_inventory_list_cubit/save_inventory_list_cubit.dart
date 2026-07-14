import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:inventory/inventory.dart';
import 'package:inventory/applications/managers/inventory_data_manager.dart';
import 'package:inventory/domain/entities/inventory_entity.dart';
import 'package:inventory/applications/data/models/inventory_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

import 'package:branch/view_models/branch_selection_cubit/branch_selection_cubit.dart';

// Inventory save list item state
part 'save_inventory_list_state.dart';

// Start Inventory Save List Item Cubit from here
class SaveInventoryListCubit extends Cubit<SaveInventoryListState> {
  SaveInventoryListCubit({
    required this.inventoryDataManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(SaveInventoryListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  final InventoryDataManager inventoryDataManager;

  Future<void> saveInventories(
      {required List<InventoryEntity> inventories}) async {
    emit(InventoryListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    if (shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      emit(InventorySubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var inventoryEntity in inventories) {
      emit(InventorySaving());

      final InventoryFormData inventoryFormData = InventoryFormData(
        inventoryEntity: inventoryEntity,
        shopId: shopId,
        branchId: branchId,
      );

      inventoryDataManager.saveInventoryInfo(
          inventoryFormData: inventoryFormData);
    }

    emit(InventoryListSaved());
  }
}
