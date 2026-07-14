import 'package:delivery_history/data/enums/delivery_outcome.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:delivery_history/applications/data/builders/i_builder/i_delivery_history_data_builder.dart';
import 'package:delivery_history/applications/data/models/delivery_history_form_data.dart';
import 'package:delivery_history/applications/managers/delivery_history_data_manager.dart';
import 'package:delivery_history/applications/managers/delivery_history_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:delivery_history/delivery_history.dart';

part 'edit_delivery_history_state.dart';

class EditDeliveryHistoryCubit extends Cubit<EditDeliveryHistoryState> {
  EditDeliveryHistoryCubit({
    required this.deliveryHistoryFormManager,
    required this.deliveryHistoryDataManager,
    required this.deliveryHistoryDataBuilder,
    required this.riderSelectionCubit,
  }) : super(const EditDeliveryHistoryState());

  // ------- Field declarations -------
  final DeliveryHistoryFormManager deliveryHistoryFormManager;
  final DeliveryHistoryDataManager deliveryHistoryDataManager;
  final IDeliveryHistoryDataBuilder deliveryHistoryDataBuilder;

  final RiderSelectionCubit riderSelectionCubit;

  TextFieldCubit get deliveryFeeFieldCubit =>
      deliveryHistoryFormManager.deliveryFeeCubit;

  TextFieldCubit get tipAmountFieldCubit =>
      deliveryHistoryFormManager.tipAmountCubit;

  TextFieldCubit get distanceKmFieldCubit =>
      deliveryHistoryFormManager.distanceKmCubit;

  DateTimeCubit get pickedUpAtFieldCubit =>
      deliveryHistoryFormManager.pickedUpAtCubit;

  DateTimeCubit get deliveredAtFieldCubit =>
      deliveryHistoryFormManager.deliveredAtCubit;

  TextFieldCubit get customerIdFieldCubit =>
      deliveryHistoryFormManager.customerManager.idCubit;

  TextFieldCubit get customerNameFieldCubit =>
      deliveryHistoryFormManager.customerManager.nameCubit;

  TextFieldCubit get customerPhoneFieldCubit =>
      deliveryHistoryFormManager.customerManager.phoneCubit;

  TextFieldCubit get customerAddressFieldCubit =>
      deliveryHistoryFormManager.customerManager.addressCubit;

  TextFieldCubit get shopIdFieldCubit =>
      deliveryHistoryFormManager.shopManager.idCubit;

  TextFieldCubit get shopNameFieldCubit =>
      deliveryHistoryFormManager.shopManager.nameCubit;

  TextFieldCubit get shopAddressFieldCubit =>
      deliveryHistoryFormManager.shopManager.addressCubit;

  EnumOptionCubit<DeliveryOutcome> get deliveryOutcomeNameFieldCubit =>
      deliveryHistoryFormManager.deliveryOutcomeManager.nameCubit;

  TextFieldCubit get notesFieldCubit => deliveryHistoryFormManager.notesCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    deliveryHistoryFormManager.clear();
    emit(const EditDeliveryHistoryState());
  }

  void initialize(DeliveryHistoryEntity? deliveryHistory) {
    final bool isUpdate = deliveryHistory?.id != null;
    final String? riderId = riderSelectionCubit.selectedRider?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        deliveryHistoryId: deliveryHistory?.id,
        riderId: riderId,
      ),
    );

    if (!isUpdate || deliveryHistory == null) return;

    deliveryFeeFieldCubit
        .onChanged(deliveryHistory.deliveryFee?.toFormattedString());

    tipAmountFieldCubit
        .onChanged(deliveryHistory.tipAmount?.toFormattedString());

    distanceKmFieldCubit
        .onChanged(deliveryHistory.distanceKm?.toFormattedString());

    customerIdFieldCubit.onChanged(deliveryHistory.customer?.id);

    customerNameFieldCubit.onChanged(deliveryHistory.customer?.name);

    customerPhoneFieldCubit.onChanged(deliveryHistory.customer?.phone);

    customerAddressFieldCubit.onChanged(deliveryHistory.customer?.address);

    shopIdFieldCubit.onChanged(deliveryHistory.shop?.id);

    shopNameFieldCubit.onChanged(deliveryHistory.shop?.name);

    shopAddressFieldCubit.onChanged(deliveryHistory.shop?.address);

    notesFieldCubit.onChanged(deliveryHistory.notes);
  }

  // -------- Submit DeliveryHistory Edit Form -------------
  void submitDeliveryHistoryForm({String? deliveryHistoryId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        deliveryHistoryFormManager.validate(
            isCreating: deliveryHistoryId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed(
              'DeliveryHistory Form validation failed')));
      return;
    }

    submit(deliveryHistoryId: deliveryHistoryId);
  }

  // ----- Save / Update the DeliveryHistory Entity -------
  Future<void> submit({String? deliveryHistoryId}) async {
    final DeliveryHistoryFormData? deliveryHistoryFormData =
        _buildDeliveryHistoryFormData(deliveryHistoryId: deliveryHistoryId);

    if (deliveryHistoryFormData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Invalid DeliveryHistory Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (deliveryHistoryId == null) {
        deliveryHistoryId =
            await deliveryHistoryDataManager.saveDeliveryHistoryInfo(
                deliveryHistoryFormData: deliveryHistoryFormData);
      } else {
        await deliveryHistoryDataManager.updateDeliveryHistoryInfo(
            deliveryHistoryFormData: deliveryHistoryFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  DeliveryHistoryFormData? _buildDeliveryHistoryFormData(
      {String? deliveryHistoryId}) {
    final DeliveryHistoryEntity? deliveryHistoryEntity =
        deliveryHistoryFormManager.getDeliveryHistoryEntity(
      deliveryHistoryId: deliveryHistoryId ?? state.deliveryHistoryId,
    );

    return deliveryHistoryDataBuilder.buildFormData(
      deliveryHistoryEntity: deliveryHistoryEntity,
      riderId: state.riderId,
    );
  }
}
