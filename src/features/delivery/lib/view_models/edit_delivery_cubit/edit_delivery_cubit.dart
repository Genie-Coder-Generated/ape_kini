import 'package:delivery/data/enums/delivered_by_type.dart';

import 'package:delivery/data/enums/delivery_status.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:delivery/applications/data/builders/i_builder/i_delivery_data_builder.dart';
import 'package:delivery/applications/data/models/delivery_form_data.dart';
import 'package:delivery/applications/managers/delivery_data_manager.dart';
import 'package:delivery/applications/managers/delivery_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:delivery/applications/managers/delivery_image_state_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:delivery/delivery.dart';

part 'edit_delivery_state.dart';

class EditDeliveryCubit extends Cubit<EditDeliveryState> {
  EditDeliveryCubit({
    required this.deliveryFormManager,
    required this.deliveryDataManager,
    required this.deliveryDataBuilder,
    required this.deliveryImageStateManager,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(const EditDeliveryState());

  // ------- Field declarations -------
  final DeliveryFormManager deliveryFormManager;
  final DeliveryDataManager deliveryDataManager;
  final IDeliveryDataBuilder deliveryDataBuilder;

  final DeliveryImageStateManager deliveryImageStateManager;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  ImageFieldCubit get proofOfDeliveryImgUrlFieldCubit =>
      deliveryFormManager.proofOfDeliveryImgUrlCubit;

  ImageFieldCubit get customerSignatureImgUrlFieldCubit =>
      deliveryFormManager.customerSignatureImgUrlCubit;

  TextFieldCubit get deliveryFeeFieldCubit =>
      deliveryFormManager.deliveryFeeCubit;

  TextFieldCubit get riderCommissionFieldCubit =>
      deliveryFormManager.riderCommissionCubit;

  TextFieldCubit get totalPriceFieldCubit =>
      deliveryFormManager.totalPriceCubit;

  TextFieldCubit get riderIdFieldCubit =>
      deliveryFormManager.riderManager.idCubit;

  TextFieldCubit get riderNameFieldCubit =>
      deliveryFormManager.riderManager.nameCubit;

  TextFieldCubit get riderImgUrlFieldCubit =>
      deliveryFormManager.riderManager.imgUrlCubit;

  EnumOptionCubit<DeliveredByType> get deliveredByTypeNameFieldCubit =>
      deliveryFormManager.deliveredByTypeManager.nameCubit;

  EnumOptionCubit<DeliveryStatus> get deliveryStatusNameFieldCubit =>
      deliveryFormManager.deliveryStatusManager.nameCubit;

  TextFieldCubit get deliveryNotesFieldCubit =>
      deliveryFormManager.deliveryNotesCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    deliveryFormManager.clear();
    emit(const EditDeliveryState());
  }

  void initialize(DeliveryEntity? delivery) {
    final bool isUpdate = delivery?.id != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        deliveryId: delivery?.id,
        shopId: shopId,
        branchId: branchId,
      ),
    );

    if (!isUpdate || delivery == null) return;

    deliveryFeeFieldCubit.onChanged(delivery.deliveryFee?.toFormattedString());

    riderCommissionFieldCubit
        .onChanged(delivery.riderCommission?.toFormattedString());

    totalPriceFieldCubit.onChanged(delivery.totalPrice?.toFormattedString());

    riderIdFieldCubit.onChanged(delivery.rider?.id);

    riderNameFieldCubit.onChanged(delivery.rider?.name);

    riderImgUrlFieldCubit.onChanged(delivery.rider?.imgUrl);

    deliveryNotesFieldCubit.onChanged(delivery.deliveryNotes);
  }

  // -------- Submit Delivery Edit Form -------------
  void submitDeliveryForm({String? deliveryId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        deliveryFormManager.validate(isCreating: deliveryId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Delivery Form validation failed')));
      return;
    }

    submit(deliveryId: deliveryId);
  }

  // ----- Save / Update the Delivery Entity -------
  Future<void> submit({String? deliveryId}) async {
    final DeliveryFormData? deliveryFormData =
        _buildDeliveryFormData(deliveryId: deliveryId);

    if (deliveryFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Delivery Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (deliveryId == null) {
        deliveryId = await deliveryDataManager.saveDeliveryInfo(
            deliveryFormData: deliveryFormData);
      } else {
        await deliveryDataManager.updateDeliveryInfo(
            deliveryFormData: deliveryFormData);
      }

      await deliveryImageStateManager.uploadImage(
        deliveryId: deliveryId,
        shopId: state.shopId,
        branchId: state.branchId,
        pickedFile: deliveryFormManager.proofOfDeliveryImgUrlPickedFile,
        cubit: proofOfDeliveryImgUrlFieldCubit,
      );

      await deliveryImageStateManager.uploadImage(
        deliveryId: deliveryId,
        shopId: state.shopId,
        branchId: state.branchId,
        pickedFile: deliveryFormManager.customerSignatureImgUrlPickedFile,
        cubit: customerSignatureImgUrlFieldCubit,
      );

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  DeliveryFormData? _buildDeliveryFormData({String? deliveryId}) {
    final DeliveryEntity? deliveryEntity =
        deliveryFormManager.getDeliveryEntity(
      deliveryId: deliveryId ?? state.deliveryId,
    );

    return deliveryDataBuilder.buildFormData(
      deliveryEntity: deliveryEntity,
      shopId: state.shopId,
      branchId: state.branchId,
    );
  }
}
