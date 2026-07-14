import 'package:delivery_address/domain/entities/delivery_address_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:common/applications/managers/address_form_manager.dart';

import 'package:location_reader/location_reader.dart';

class DeliveryAddressFormManager {
  DeliveryAddressFormManager({
    required this.labelFieldCubit,
    required this.locationPickerCubit,
    required this.addressFormManager,
  });

  // ------- Declare Fields -------

  final TextFieldCubit labelFieldCubit;

  final LocationPickerCubit locationPickerCubit;

  final AddressFormManager addressFormManager;

  // ------- Getters -------

  TextFieldCubit get labelCubit => labelFieldCubit;

  LocationPickerCubit get locationCubit => locationPickerCubit;

  AddressFormManager get addressManager => addressFormManager;

  // ------- Value getters -------

  String? get label => labelFieldCubit.state.value;

  LocationEntity? get location => locationPickerCubit.state.locationEntity;

  AddressEntity? get address => addressFormManager.getAddressEntity();

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      labelFieldCubit.validate(force: isCreating),
      addressFormManager.validate(isCreating: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    labelFieldCubit.clear();

    locationPickerCubit.clear();

    addressFormManager.clear();

    debugPrint('DeliveryAddressFormManager | clear |'
        '\n label: ${labelFieldCubit.state.value}');
  }

  /// ------- Get DeliveryAddressEntity from form -------
  DeliveryAddressEntity? getDeliveryAddressEntity({
    String? deliveryAddressId,
  }) {
    // Validation is only required if creating a new deliveryAddress
    final bool isCreating = deliveryAddressId == null;

    if (!validate(isCreating: isCreating)) return null;

    return DeliveryAddressEntity(
      id: deliveryAddressId,
      label: label,
      location: location,
      address: address,
    );
  }
}
