import 'package:batch_loss/data/enums/batch_loss_reason.dart';

import 'package:batch_loss/data/enums/batch_loss_status.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:batch_loss/applications/data/builders/i_builder/i_batch_loss_data_builder.dart';
import 'package:batch_loss/applications/data/models/batch_loss_form_data.dart';
import 'package:batch_loss/applications/managers/batch_loss_data_manager.dart';
import 'package:batch_loss/applications/managers/batch_loss_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:batch_loss/applications/managers/batch_loss_image_state_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:batch_loss/batch_loss.dart';

part 'edit_batch_loss_state.dart';

class EditBatchLossCubit extends Cubit<EditBatchLossState> {
  EditBatchLossCubit({
    required this.batchLossFormManager,
    required this.batchLossDataManager,
    required this.batchLossDataBuilder,
    required this.batchLossImageStateManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(const EditBatchLossState());

  // ------- Field declarations -------
  final BatchLossFormManager batchLossFormManager;
  final BatchLossDataManager batchLossDataManager;
  final IBatchLossDataBuilder batchLossDataBuilder;

  final BatchLossImageStateManager batchLossImageStateManager;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  ImageFieldCubit get supplierImgUrlFieldCubit =>
      batchLossFormManager.supplierImgUrlCubit;

  TextFieldCubit get supplierPhoneFieldCubit =>
      batchLossFormManager.supplierPhoneCubit;

  TextFieldCubit get quantityInBaseUnitFieldCubit =>
      batchLossFormManager.quantityInBaseUnitCubit;

  TextFieldCubit get purchaseCostFieldCubit =>
      batchLossFormManager.purchaseCostCubit;

  TextFieldCubit get refundAmountFieldCubit =>
      batchLossFormManager.refundAmountCubit;

  TextFieldCubit get lossAmountFieldCubit =>
      batchLossFormManager.lossAmountCubit;

  SwitchCubit get isReturnableSwitchCubit =>
      batchLossFormManager.isReturnableCubit;

  DateTimeCubit get expiredAtFieldCubit => batchLossFormManager.expiredAtCubit;

  EnumOptionCubit<BatchLossReason> get batchLossReasonNameFieldCubit =>
      batchLossFormManager.batchLossReasonManager.nameCubit;

  EnumOptionCubit<BatchLossStatus> get batchLossStatusNameFieldCubit =>
      batchLossFormManager.batchLossStatusManager.nameCubit;

  TextFieldCubit get noteFieldCubit => batchLossFormManager.noteCubit;

  TextFieldCubit get supplierNameFieldCubit =>
      batchLossFormManager.supplierNameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    batchLossFormManager.clear();
    emit(const EditBatchLossState());
  }

  void initialize(BatchLossEntity? batchLoss) {
    final bool isUpdate = batchLoss?.id != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        batchLossId: batchLoss?.id,
        shopId: shopId,
        branchId: branchId,
      ),
    );

    if (!isUpdate || batchLoss == null) return;

    supplierPhoneFieldCubit.onChanged(batchLoss.supplierPhone);

    quantityInBaseUnitFieldCubit
        .onChanged(batchLoss.quantityInBaseUnit?.toFormattedString());

    purchaseCostFieldCubit
        .onChanged(batchLoss.purchaseCost?.toFormattedString());

    refundAmountFieldCubit
        .onChanged(batchLoss.refundAmount?.toFormattedString());

    lossAmountFieldCubit.onChanged(batchLoss.lossAmount?.toFormattedString());

    isReturnableSwitchCubit.toggle(value: batchLoss.isReturnable);

    noteFieldCubit.onChanged(batchLoss.note);

    supplierNameFieldCubit.onChanged(batchLoss.supplierName);
  }

  // -------- Submit BatchLoss Edit Form -------------
  void submitBatchLossForm({String? batchLossId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        batchLossFormManager.validate(isCreating: batchLossId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('BatchLoss Form validation failed')));
      return;
    }

    submit(batchLossId: batchLossId);
  }

  // ----- Save / Update the BatchLoss Entity -------
  Future<void> submit({String? batchLossId}) async {
    final BatchLossFormData? batchLossFormData =
        _buildBatchLossFormData(batchLossId: batchLossId);

    if (batchLossFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid BatchLoss Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (batchLossId == null) {
        batchLossId = await batchLossDataManager.saveBatchLossInfo(
            batchLossFormData: batchLossFormData);
      } else {
        await batchLossDataManager.updateBatchLossInfo(
            batchLossFormData: batchLossFormData);
      }

      await batchLossImageStateManager.uploadImage(
        batchLossId: batchLossId,
        shopId: state.shopId,
        branchId: state.branchId,
        pickedFile: batchLossFormManager.supplierImgUrlPickedFile,
        cubit: supplierImgUrlFieldCubit,
      );

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  BatchLossFormData? _buildBatchLossFormData({String? batchLossId}) {
    final BatchLossEntity? batchLossEntity =
        batchLossFormManager.getBatchLossEntity(
      batchLossId: batchLossId ?? state.batchLossId,
    );

    return batchLossDataBuilder.buildFormData(
      batchLossEntity: batchLossEntity,
      shopId: state.shopId,
      branchId: state.branchId,
    );
  }
}
