import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:inventory/applications/data/builders/i_builder/i_inventory_data_builder.dart';
import 'package:inventory/applications/data/models/inventory_form_data.dart';
import 'package:inventory/applications/managers/inventory_data_manager.dart';
import 'package:inventory/applications/managers/inventory_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:inventory/inventory.dart';

part 'edit_inventory_state.dart';

class EditInventoryCubit extends Cubit<EditInventoryState> {
  EditInventoryCubit({
    required this.inventoryFormManager,
    required this.inventoryDataManager,
    required this.inventoryDataBuilder,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(const EditInventoryState());

  // ------- Field declarations -------
  final InventoryFormManager inventoryFormManager;
  final InventoryDataManager inventoryDataManager;
  final IInventoryDataBuilder inventoryDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  TextFieldCubit get binLocationFieldCubit =>
      inventoryFormManager.binLocationCubit;

  TextFieldCubit get currentStockFieldCubit =>
      inventoryFormManager.currentStockCubit;

  TextFieldCubit get reservedStockFieldCubit =>
      inventoryFormManager.reservedStockCubit;

  TextFieldCubit get availableStockFieldCubit =>
      inventoryFormManager.availableStockCubit;

  TextFieldCubit get minStockLevelFieldCubit =>
      inventoryFormManager.minStockLevelCubit;

  TextFieldCubit get reorderQuantityFieldCubit =>
      inventoryFormManager.reorderQuantityCubit;

  TextFieldCubit get branchPriceFieldCubit =>
      inventoryFormManager.branchPriceCubit;

  SwitchCubit get isLowStockSwitchCubit => inventoryFormManager.isLowStockCubit;

  SwitchCubit get isActiveSwitchCubit => inventoryFormManager.isActiveCubit;

  DateTimeCubit get lastSoldAtFieldCubit =>
      inventoryFormManager.lastSoldAtCubit;

  DateTimeCubit get lastRestockedAtFieldCubit =>
      inventoryFormManager.lastRestockedAtCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    inventoryFormManager.clear();
    emit(const EditInventoryState());
  }

  void initialize(InventoryEntity? inventory) {
    final bool isUpdate = inventory?.batchId != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        inventoryId: inventory?.batchId,
        shopId: shopId,
        branchId: branchId,
      ),
    );

    if (!isUpdate || inventory == null) return;

    binLocationFieldCubit.onChanged(inventory.binLocation);

    currentStockFieldCubit
        .onChanged(inventory.currentStock?.toFormattedString());

    reservedStockFieldCubit
        .onChanged(inventory.reservedStock?.toFormattedString());

    availableStockFieldCubit
        .onChanged(inventory.availableStock?.toFormattedString());

    minStockLevelFieldCubit
        .onChanged(inventory.minStockLevel?.toFormattedString());

    reorderQuantityFieldCubit
        .onChanged(inventory.reorderQuantity?.toFormattedString());

    branchPriceFieldCubit.onChanged(inventory.branchPrice?.toFormattedString());

    isLowStockSwitchCubit.toggle(value: inventory.isLowStock);

    isActiveSwitchCubit.toggle(value: inventory.isActive);
  }

  // -------- Submit Inventory Edit Form -------------
  void submitInventoryForm({String? inventoryId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        inventoryFormManager.validate(isCreating: inventoryId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Inventory Form validation failed')));
      return;
    }

    submit(inventoryId: inventoryId);
  }

  // ----- Save / Update the Inventory Entity -------
  Future<void> submit({String? inventoryId}) async {
    final InventoryFormData? inventoryFormData =
        _buildInventoryFormData(inventoryId: inventoryId);

    if (inventoryFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Inventory Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (inventoryId == null) {
        inventoryId = await inventoryDataManager.saveInventoryInfo(
            inventoryFormData: inventoryFormData);
      } else {
        await inventoryDataManager.updateInventoryInfo(
            inventoryFormData: inventoryFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  InventoryFormData? _buildInventoryFormData({String? inventoryId}) {
    final InventoryEntity? inventoryEntity =
        inventoryFormManager.getInventoryEntity(
      inventoryId: inventoryId ?? state.inventoryId,
    );

    return inventoryDataBuilder.buildFormData(
      inventoryEntity: inventoryEntity,
      shopId: state.shopId,
      branchId: state.branchId,
    );
  }
}
