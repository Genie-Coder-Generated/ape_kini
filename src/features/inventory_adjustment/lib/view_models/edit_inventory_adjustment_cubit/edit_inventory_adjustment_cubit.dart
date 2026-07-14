import 'package:inventory_adjustment/data/enums/adjustment_type.dart';

import 'package:inventory_adjustment/data/enums/adjustment_reason.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:inventory_adjustment/applications/data/builders/i_builder/i_inventory_adjustment_data_builder.dart';
import 'package:inventory_adjustment/applications/data/models/inventory_adjustment_form_data.dart';
import 'package:inventory_adjustment/applications/managers/inventory_adjustment_data_manager.dart';
import 'package:inventory_adjustment/applications/managers/inventory_adjustment_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:inventory_adjustment/inventory_adjustment.dart';

part 'edit_inventory_adjustment_state.dart';

class EditInventoryAdjustmentCubit extends Cubit<EditInventoryAdjustmentState> {
  EditInventoryAdjustmentCubit({
    required this.inventoryAdjustmentFormManager,
    required this.inventoryAdjustmentDataManager,
    required this.inventoryAdjustmentDataBuilder,
    required this.shopSelectionCubit,
  }) : super(const EditInventoryAdjustmentState());

  // ------- Field declarations -------
  final InventoryAdjustmentFormManager inventoryAdjustmentFormManager;
  final InventoryAdjustmentDataManager inventoryAdjustmentDataManager;
  final IInventoryAdjustmentDataBuilder inventoryAdjustmentDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  TextFieldCubit get variantNameFieldCubit =>
      inventoryAdjustmentFormManager.variantNameCubit;

  TextFieldCubit get batchNumberFieldCubit =>
      inventoryAdjustmentFormManager.batchNumberCubit;

  TextFieldCubit get previousQuantityFieldCubit =>
      inventoryAdjustmentFormManager.previousQuantityCubit;

  TextFieldCubit get adjustedQuantityFieldCubit =>
      inventoryAdjustmentFormManager.adjustedQuantityCubit;

  TextFieldCubit get newQuantityFieldCubit =>
      inventoryAdjustmentFormManager.newQuantityCubit;

  TextFieldCubit get unitCostFieldCubit =>
      inventoryAdjustmentFormManager.unitCostCubit;

  TextFieldCubit get totalValueFieldCubit =>
      inventoryAdjustmentFormManager.totalValueCubit;

  TextFieldCubit get productIdFieldCubit =>
      inventoryAdjustmentFormManager.productManager.idCubit;

  TextFieldCubit get productNameFieldCubit =>
      inventoryAdjustmentFormManager.productManager.nameCubit;

  TextFieldCubit get productImgUrlFieldCubit =>
      inventoryAdjustmentFormManager.productManager.imgUrlCubit;

  TextFieldCubit get adjustedByIdFieldCubit =>
      inventoryAdjustmentFormManager.adjustedByManager.idCubit;

  TextFieldCubit get adjustedByNameFieldCubit =>
      inventoryAdjustmentFormManager.adjustedByManager.nameCubit;

  EnumOptionCubit<AdjustmentType> get adjustmentTypeNameFieldCubit =>
      inventoryAdjustmentFormManager.adjustmentTypeManager.nameCubit;

  EnumOptionCubit<AdjustmentReason> get reasonNameFieldCubit =>
      inventoryAdjustmentFormManager.reasonManager.nameCubit;

  TextFieldCubit get notesFieldCubit =>
      inventoryAdjustmentFormManager.notesCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    inventoryAdjustmentFormManager.clear();
    emit(const EditInventoryAdjustmentState());
  }

  void initialize(InventoryAdjustmentEntity? inventoryAdjustment) {
    final bool isUpdate = inventoryAdjustment?.id != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        inventoryAdjustmentId: inventoryAdjustment?.id,
        shopId: shopId,
      ),
    );

    if (!isUpdate || inventoryAdjustment == null) return;

    variantNameFieldCubit.onChanged(inventoryAdjustment.variantName);

    batchNumberFieldCubit.onChanged(inventoryAdjustment.batchNumber);

    previousQuantityFieldCubit
        .onChanged(inventoryAdjustment.previousQuantity?.toFormattedString());

    adjustedQuantityFieldCubit
        .onChanged(inventoryAdjustment.adjustedQuantity?.toFormattedString());

    newQuantityFieldCubit
        .onChanged(inventoryAdjustment.newQuantity?.toFormattedString());

    unitCostFieldCubit
        .onChanged(inventoryAdjustment.unitCost?.toFormattedString());

    totalValueFieldCubit
        .onChanged(inventoryAdjustment.totalValue?.toFormattedString());

    productIdFieldCubit.onChanged(inventoryAdjustment.product?.id);

    productNameFieldCubit.onChanged(inventoryAdjustment.product?.name);

    productImgUrlFieldCubit.onChanged(inventoryAdjustment.product?.imgUrl);

    adjustedByIdFieldCubit.onChanged(inventoryAdjustment.adjustedBy?.id);

    adjustedByNameFieldCubit.onChanged(inventoryAdjustment.adjustedBy?.name);

    notesFieldCubit.onChanged(inventoryAdjustment.notes);
  }

  // -------- Submit InventoryAdjustment Edit Form -------------
  void submitInventoryAdjustmentForm({String? inventoryAdjustmentId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        inventoryAdjustmentFormManager.validate(
            isCreating: inventoryAdjustmentId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed(
              'InventoryAdjustment Form validation failed')));
      return;
    }

    submit(inventoryAdjustmentId: inventoryAdjustmentId);
  }

  // ----- Save / Update the InventoryAdjustment Entity -------
  Future<void> submit({String? inventoryAdjustmentId}) async {
    final InventoryAdjustmentFormData? inventoryAdjustmentFormData =
        _buildInventoryAdjustmentFormData(
            inventoryAdjustmentId: inventoryAdjustmentId);

    if (inventoryAdjustmentFormData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Invalid InventoryAdjustment Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (inventoryAdjustmentId == null) {
        inventoryAdjustmentId =
            await inventoryAdjustmentDataManager.saveInventoryAdjustmentInfo(
                inventoryAdjustmentFormData: inventoryAdjustmentFormData);
      } else {
        await inventoryAdjustmentDataManager.updateInventoryAdjustmentInfo(
            inventoryAdjustmentFormData: inventoryAdjustmentFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  InventoryAdjustmentFormData? _buildInventoryAdjustmentFormData(
      {String? inventoryAdjustmentId}) {
    final InventoryAdjustmentEntity? inventoryAdjustmentEntity =
        inventoryAdjustmentFormManager.getInventoryAdjustmentEntity(
      inventoryAdjustmentId:
          inventoryAdjustmentId ?? state.inventoryAdjustmentId,
    );

    return inventoryAdjustmentDataBuilder.buildFormData(
      inventoryAdjustmentEntity: inventoryAdjustmentEntity,
      shopId: state.shopId,
    );
  }
}
