import 'package:rider/data/enums/vehicle_type.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:rider/applications/data/builders/i_builder/i_rider_data_builder.dart';
import 'package:rider/applications/data/models/rider_form_data.dart';
import 'package:rider/applications/managers/rider_data_manager.dart';
import 'package:rider/applications/managers/rider_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:rider/applications/managers/rider_image_state_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:rider/rider.dart';

part 'edit_rider_state.dart';

class EditRiderCubit extends Cubit<EditRiderState> {
  EditRiderCubit({
    required this.riderFormManager,
    required this.riderDataManager,
    required this.riderDataBuilder,
    required this.riderImageStateManager,
  }) : super(const EditRiderState());

  // ------- Field declarations -------
  final RiderFormManager riderFormManager;
  final RiderDataManager riderDataManager;
  final IRiderDataBuilder riderDataBuilder;

  final RiderImageStateManager riderImageStateManager;

  ImageFieldCubit get imgUrlFieldCubit => riderFormManager.imgUrlCubit;

  TextFieldCubit get nameFieldCubit => riderFormManager.nameCubit;

  TextFieldCubit get vehicleNumberFieldCubit =>
      riderFormManager.vehicleNumberCubit;

  TextFieldCubit get phoneFieldCubit => riderFormManager.phoneCubit;

  TextFieldCubit get currentOrdersFieldCubit =>
      riderFormManager.currentOrdersCubit;

  TextFieldCubit get completedDeliveriesFieldCubit =>
      riderFormManager.completedDeliveriesCubit;

  TextFieldCubit get ratingFieldCubit => riderFormManager.ratingCubit;

  SwitchCubit get isAvailableSwitchCubit => riderFormManager.isAvailableCubit;

  TextFieldCubit get addressStreetFieldCubit =>
      riderFormManager.addressManager.streetCubit;

  TextFieldCubit get addressCityFieldCubit =>
      riderFormManager.addressManager.cityCubit;

  TextFieldCubit get addressAreaFieldCubit =>
      riderFormManager.addressManager.areaCubit;

  EnumOptionCubit<VehicleType> get vehicleTypeNameFieldCubit =>
      riderFormManager.vehicleTypeManager.nameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    riderFormManager.clear();
    emit(const EditRiderState());
  }

  void initialize(RiderEntity? rider) {
    final bool isUpdate = rider?.id != null;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        riderId: rider?.id,
      ),
    );

    if (!isUpdate || rider == null) return;

    nameFieldCubit.onChanged(rider.name);

    vehicleNumberFieldCubit.onChanged(rider.vehicleNumber);

    phoneFieldCubit.onChanged(rider.phone);

    currentOrdersFieldCubit.onChanged(rider.currentOrders.toString());

    completedDeliveriesFieldCubit
        .onChanged(rider.completedDeliveries.toString());

    ratingFieldCubit.onChanged(rider.rating?.toFormattedString());

    isAvailableSwitchCubit.toggle(value: rider.isAvailable);

    addressStreetFieldCubit.onChanged(rider.address?.street);

    addressCityFieldCubit.onChanged(rider.address?.city);

    addressAreaFieldCubit.onChanged(rider.address?.area);
  }

  // -------- Submit Rider Edit Form -------------
  void submitRiderForm({String? riderId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        riderFormManager.validate(isCreating: riderId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Rider Form validation failed')));
      return;
    }

    submit(riderId: riderId);
  }

  // ----- Save / Update the Rider Entity -------
  Future<void> submit({String? riderId}) async {
    final RiderFormData? riderFormData = _buildRiderFormData(riderId: riderId);

    if (riderFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Rider Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (riderId == null) {
        riderId =
            await riderDataManager.saveRiderInfo(riderFormData: riderFormData);
      } else {
        await riderDataManager.updateRiderInfo(riderFormData: riderFormData);
      }

      await riderImageStateManager.uploadImage(
        riderId: riderId,
        pickedFile: riderFormManager.imgUrlPickedFile,
        cubit: imgUrlFieldCubit,
      );

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  RiderFormData? _buildRiderFormData({String? riderId}) {
    final RiderEntity? riderEntity = riderFormManager.getRiderEntity(
      riderId: riderId ?? state.riderId,
    );

    return riderDataBuilder.buildFormData(
      riderEntity: riderEntity,
    );
  }
}
