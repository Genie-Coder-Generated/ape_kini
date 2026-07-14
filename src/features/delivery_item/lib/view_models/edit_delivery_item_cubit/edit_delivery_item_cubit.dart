import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:delivery_item/applications/data/builders/i_builder/i_delivery_item_data_builder.dart';
import 'package:delivery_item/applications/data/models/delivery_item_form_data.dart';
import 'package:delivery_item/applications/managers/delivery_item_data_manager.dart';
import 'package:delivery_item/applications/managers/delivery_item_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:delivery_item/delivery_item.dart';

part 'edit_delivery_item_state.dart';

class EditDeliveryItemCubit extends Cubit<EditDeliveryItemState> {
  EditDeliveryItemCubit({
    required this.deliveryItemFormManager,
    required this.deliveryItemDataManager,
    required this.deliveryItemDataBuilder,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
    required this.deliverySelectionCubit,
  }) : super(const EditDeliveryItemState());

  // ------- Field declarations -------
  final DeliveryItemFormManager deliveryItemFormManager;
  final DeliveryItemDataManager deliveryItemDataManager;
  final IDeliveryItemDataBuilder deliveryItemDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  final DeliverySelectionCubit deliverySelectionCubit;

  TextFieldCubit get deliveredQtyFieldCubit =>
      deliveryItemFormManager.deliveredQtyCubit;

  SwitchCubit get isReturnSwitchCubit => deliveryItemFormManager.isReturnCubit;

  TextFieldCubit get productNameFieldCubit =>
      deliveryItemFormManager.productManager.nameCubit;

  ImageFieldCubit get productImgUrlFieldCubit =>
      deliveryItemFormManager.productManager.imgUrlCubit;

  TextFieldCubit get selectedUnitUnitNameFieldCubit =>
      deliveryItemFormManager.selectedUnitManager.unitNameCubit;

  TextFieldCubit get selectedUnitShortNameFieldCubit =>
      deliveryItemFormManager.selectedUnitManager.shortNameCubit;

  TextFieldCubit get selectedUnitConversionFactorFieldCubit =>
      deliveryItemFormManager.selectedUnitManager.conversionFactorCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    deliveryItemFormManager.clear();
    emit(const EditDeliveryItemState());
  }

  void initialize(DeliveryItemEntity? deliveryItem) {
    final bool isUpdate = deliveryItem?.id != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;
    final String? deliveryId = deliverySelectionCubit.selectedDelivery?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        deliveryItemId: deliveryItem?.id,
        shopId: shopId,
        branchId: branchId,
        deliveryId: deliveryId,
      ),
    );

    if (!isUpdate || deliveryItem == null) return;

    deliveredQtyFieldCubit
        .onChanged(deliveryItem.deliveredQty?.toFormattedString());

    isReturnSwitchCubit.toggle(value: deliveryItem.isReturn);

    productNameFieldCubit.onChanged(deliveryItem.product?.name);

    selectedUnitUnitNameFieldCubit
        .onChanged(deliveryItem.selectedUnit?.unitName);

    selectedUnitShortNameFieldCubit
        .onChanged(deliveryItem.selectedUnit?.shortName);

    selectedUnitConversionFactorFieldCubit.onChanged(
        deliveryItem.selectedUnit?.conversionFactor?.toFormattedString());
  }

  // -------- Submit DeliveryItem Edit Form -------------
  void submitDeliveryItemForm({String? deliveryItemId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        deliveryItemFormManager.validate(isCreating: deliveryItemId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('DeliveryItem Form validation failed')));
      return;
    }

    submit(deliveryItemId: deliveryItemId);
  }

  // ----- Save / Update the DeliveryItem Entity -------
  Future<void> submit({String? deliveryItemId}) async {
    final DeliveryItemFormData? deliveryItemFormData =
        _buildDeliveryItemFormData(deliveryItemId: deliveryItemId);

    if (deliveryItemFormData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Invalid DeliveryItem Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (deliveryItemId == null) {
        deliveryItemId = await deliveryItemDataManager.saveDeliveryItemInfo(
            deliveryItemFormData: deliveryItemFormData);
      } else {
        await deliveryItemDataManager.updateDeliveryItemInfo(
            deliveryItemFormData: deliveryItemFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  DeliveryItemFormData? _buildDeliveryItemFormData({String? deliveryItemId}) {
    final DeliveryItemEntity? deliveryItemEntity =
        deliveryItemFormManager.getDeliveryItemEntity(
      deliveryItemId: deliveryItemId ?? state.deliveryItemId,
    );

    return deliveryItemDataBuilder.buildFormData(
      deliveryItemEntity: deliveryItemEntity,
      shopId: state.shopId,
      branchId: state.branchId,
      deliveryId: state.deliveryId,
    );
  }
}
