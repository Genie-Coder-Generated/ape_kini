import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:batch/applications/data/builders/i_builder/i_batch_data_builder.dart';
import 'package:batch/applications/data/models/batch_form_data.dart';
import 'package:batch/applications/managers/batch_data_manager.dart';
import 'package:batch/applications/managers/batch_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:batch/batch.dart';

part 'edit_batch_state.dart';

class EditBatchCubit extends Cubit<EditBatchState> {
  EditBatchCubit({
    required this.batchFormManager,
    required this.batchDataManager,
    required this.batchDataBuilder,
    required this.shopSelectionCubit,
    required this.productSelectionCubit,
  }) : super(const EditBatchState());

  // ------- Field declarations -------
  final BatchFormManager batchFormManager;
  final BatchDataManager batchDataManager;
  final IBatchDataBuilder batchDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final ProductSelectionCubit productSelectionCubit;

  TextFieldCubit get purchaseQuantityFieldCubit =>
      batchFormManager.purchaseQuantityCubit;

  TextFieldCubit get purchaseCostTotalFieldCubit =>
      batchFormManager.purchaseCostTotalCubit;

  TextFieldCubit get vatAmountFieldCubit => batchFormManager.vatAmountCubit;

  TextFieldCubit get transportCostFieldCubit =>
      batchFormManager.transportCostCubit;

  TextFieldCubit get handlingCostFieldCubit =>
      batchFormManager.handlingCostCubit;

  TextFieldCubit get totalCostFieldCubit => batchFormManager.totalCostCubit;

  TextFieldCubit get purchaseCostPerUnitFieldCubit =>
      batchFormManager.purchaseCostPerUnitCubit;

  TextFieldCubit get baseUnitCostFieldCubit =>
      batchFormManager.baseUnitCostCubit;

  TextFieldCubit get purchaseQuantityInBaseUnitFieldCubit =>
      batchFormManager.purchaseQuantityInBaseUnitCubit;

  TextFieldCubit get remainingQuantityInBaseUnitFieldCubit =>
      batchFormManager.remainingQuantityInBaseUnitCubit;

  DateTimeCubit get expiredDateFieldCubit => batchFormManager.expiredDateCubit;

  DateTimeCubit get lastSoldAtFieldCubit => batchFormManager.lastSoldAtCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    batchFormManager.clear();
    emit(const EditBatchState());
  }

  void initialize(BatchEntity? batch) {
    final bool isUpdate = batch?.batchId != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? productId = productSelectionCubit.selectedProduct?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        batchId: batch?.batchId,
        shopId: shopId,
        productId: productId,
      ),
    );

    if (!isUpdate || batch == null) return;

    purchaseQuantityFieldCubit
        .onChanged(batch.purchaseQuantity?.toFormattedString());

    purchaseCostTotalFieldCubit
        .onChanged(batch.purchaseCostTotal?.toFormattedString());

    vatAmountFieldCubit.onChanged(batch.vatAmount?.toFormattedString());

    transportCostFieldCubit.onChanged(batch.transportCost?.toFormattedString());

    handlingCostFieldCubit.onChanged(batch.handlingCost?.toFormattedString());

    totalCostFieldCubit.onChanged(batch.totalCost?.toFormattedString());

    purchaseCostPerUnitFieldCubit
        .onChanged(batch.purchaseCostPerUnit?.toFormattedString());

    baseUnitCostFieldCubit.onChanged(batch.baseUnitCost?.toFormattedString());

    purchaseQuantityInBaseUnitFieldCubit
        .onChanged(batch.purchaseQuantityInBaseUnit?.toFormattedString());

    remainingQuantityInBaseUnitFieldCubit
        .onChanged(batch.remainingQuantityInBaseUnit?.toFormattedString());
  }

  // -------- Submit Batch Edit Form -------------
  void submitBatchForm({String? batchId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        batchFormManager.validate(isCreating: batchId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Batch Form validation failed')));
      return;
    }

    submit(batchId: batchId);
  }

  // ----- Save / Update the Batch Entity -------
  Future<void> submit({String? batchId}) async {
    final BatchFormData? batchFormData = _buildBatchFormData(batchId: batchId);

    if (batchFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Batch Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (batchId == null) {
        batchId =
            await batchDataManager.saveBatchInfo(batchFormData: batchFormData);
      } else {
        await batchDataManager.updateBatchInfo(batchFormData: batchFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  BatchFormData? _buildBatchFormData({String? batchId}) {
    final BatchEntity? batchEntity = batchFormManager.getBatchEntity(
      batchId: batchId ?? state.batchId,
    );

    return batchDataBuilder.buildFormData(
      batchEntity: batchEntity,
      shopId: state.shopId,
      productId: state.productId,
    );
  }
}
