import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:inventory_adjustment/inventory_adjustment.dart';
import 'package:inventory_adjustment/applications/managers/inventory_adjustment_data_manager.dart';
import 'package:inventory_adjustment/domain/entities/inventory_adjustment_entity.dart';
import 'package:inventory_adjustment/applications/data/models/inventory_adjustment_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

// InventoryAdjustment save list item state
part 'save_inventory_adjustment_list_state.dart';

// Start InventoryAdjustment Save List Item Cubit from here
class SaveInventoryAdjustmentListCubit
    extends Cubit<SaveInventoryAdjustmentListState> {
  SaveInventoryAdjustmentListCubit({
    required this.inventoryAdjustmentDataManager,
    required this.shopSelectionCubit,
  }) : super(SaveInventoryAdjustmentListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final InventoryAdjustmentDataManager inventoryAdjustmentDataManager;

  Future<void> saveInventoryAdjustments(
      {required List<InventoryAdjustmentEntity> inventoryAdjustments}) async {
    emit(InventoryAdjustmentListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;

    if (shopId == null || shopId.isEmpty) {
      emit(InventoryAdjustmentSubmissionFailed(
          message: 'Selection Data not Found'));
      return;
    }

    for (var inventoryAdjustmentEntity in inventoryAdjustments) {
      emit(InventoryAdjustmentSaving());

      final InventoryAdjustmentFormData inventoryAdjustmentFormData =
          InventoryAdjustmentFormData(
        inventoryAdjustmentEntity: inventoryAdjustmentEntity,
        shopId: shopId,
      );

      inventoryAdjustmentDataManager.saveInventoryAdjustmentInfo(
          inventoryAdjustmentFormData: inventoryAdjustmentFormData);
    }

    emit(InventoryAdjustmentListSaved());
  }
}
