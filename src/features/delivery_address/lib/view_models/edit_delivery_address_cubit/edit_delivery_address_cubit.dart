import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:delivery_address/applications/data/builders/i_builder/i_delivery_address_data_builder.dart';
import 'package:delivery_address/applications/data/models/delivery_address_form_data.dart';
import 'package:delivery_address/applications/managers/delivery_address_data_manager.dart';
import 'package:delivery_address/applications/managers/delivery_address_form_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:delivery_address/delivery_address.dart';

import 'package:location_reader/location_reader.dart';

part 'edit_delivery_address_state.dart';

class EditDeliveryAddressCubit extends Cubit<EditDeliveryAddressState> {
  EditDeliveryAddressCubit({
    required this.deliveryAddressFormManager,
    required this.deliveryAddressDataManager,
    required this.deliveryAddressDataBuilder,
  }) : super(const EditDeliveryAddressState());

  // ------- Field declarations -------
  final DeliveryAddressFormManager deliveryAddressFormManager;
  final DeliveryAddressDataManager deliveryAddressDataManager;
  final IDeliveryAddressDataBuilder deliveryAddressDataBuilder;

  TextFieldCubit get labelFieldCubit => deliveryAddressFormManager.labelCubit;

  LocationPickerCubit get locationPickerCubit =>
      deliveryAddressFormManager.locationCubit;

  TextFieldCubit get addressStreetFieldCubit =>
      deliveryAddressFormManager.addressManager.streetCubit;

  TextFieldCubit get addressAreaFieldCubit =>
      deliveryAddressFormManager.addressManager.areaCubit;

  TextFieldCubit get addressCityFieldCubit =>
      deliveryAddressFormManager.addressManager.cityCubit;

  TextFieldCubit get addressStateFieldCubit =>
      deliveryAddressFormManager.addressManager.stateCubit;

  TextFieldCubit get addressPostalCodeFieldCubit =>
      deliveryAddressFormManager.addressManager.postalCodeCubit;

  TextFieldCubit get addressCountryFieldCubit =>
      deliveryAddressFormManager.addressManager.countryCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    deliveryAddressFormManager.clear();
    emit(const EditDeliveryAddressState());
  }

  void initialize(DeliveryAddressEntity? deliveryAddress) {
    final bool isUpdate = deliveryAddress?.id != null;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        deliveryAddressId: deliveryAddress?.id,
      ),
    );

    if (!isUpdate || deliveryAddress == null) return;

    labelFieldCubit.onChanged(deliveryAddress.label);

    addressStreetFieldCubit.onChanged(deliveryAddress.address?.street);

    addressAreaFieldCubit.onChanged(deliveryAddress.address?.area);

    addressCityFieldCubit.onChanged(deliveryAddress.address?.city);

    addressStateFieldCubit.onChanged(deliveryAddress.address?.state);

    addressPostalCodeFieldCubit.onChanged(deliveryAddress.address?.postalCode);

    addressCountryFieldCubit.onChanged(deliveryAddress.address?.country);
  }

  // -------- Submit DeliveryAddress Edit Form -------------
  void submitDeliveryAddressForm({String? deliveryAddressId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        deliveryAddressFormManager.validate(
            isCreating: deliveryAddressId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed(
              'DeliveryAddress Form validation failed')));
      return;
    }

    submit(deliveryAddressId: deliveryAddressId);
  }

  // ----- Save / Update the DeliveryAddress Entity -------
  Future<void> submit({String? deliveryAddressId}) async {
    final DeliveryAddressFormData? deliveryAddressFormData =
        _buildDeliveryAddressFormData(deliveryAddressId: deliveryAddressId);

    if (deliveryAddressFormData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Invalid DeliveryAddress Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (deliveryAddressId == null) {
        deliveryAddressId =
            await deliveryAddressDataManager.saveDeliveryAddressInfo(
                deliveryAddressFormData: deliveryAddressFormData);
      } else {
        await deliveryAddressDataManager.updateDeliveryAddressInfo(
            deliveryAddressFormData: deliveryAddressFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  DeliveryAddressFormData? _buildDeliveryAddressFormData(
      {String? deliveryAddressId}) {
    final DeliveryAddressEntity? deliveryAddressEntity =
        deliveryAddressFormManager.getDeliveryAddressEntity(
      deliveryAddressId: deliveryAddressId ?? state.deliveryAddressId,
    );

    return deliveryAddressDataBuilder.buildFormData(
      deliveryAddressEntity: deliveryAddressEntity,
    );
  }
}
