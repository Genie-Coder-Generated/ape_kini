import 'package:delivery_history/domain/entities/delivery_customer_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:location_reader/location_reader.dart';

class DeliveryCustomerFormManager {
  DeliveryCustomerFormManager({
    required this.nameFieldCubit,
    required this.phoneFieldCubit,
    required this.locationPickerCubit,
    required this.addressFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit nameFieldCubit;

  final TextFieldCubit phoneFieldCubit;

  final LocationPickerCubit locationPickerCubit;

  final TextFieldCubit addressFieldCubit;

  // ------- Getters -------

  TextFieldCubit get nameCubit => nameFieldCubit;

  TextFieldCubit get phoneCubit => phoneFieldCubit;

  LocationPickerCubit get locationCubit => locationPickerCubit;

  TextFieldCubit get addressCubit => addressFieldCubit;

  // ------- Value getters -------

  String? get name => nameFieldCubit.state.value;

  String? get phone => phoneFieldCubit.state.value;

  LocationEntity? get location => locationPickerCubit.state.locationEntity;

  String? get address => addressFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    nameFieldCubit.clear();

    phoneFieldCubit.clear();

    locationPickerCubit.clear();

    addressFieldCubit.clear();

    debugPrint('DeliveryCustomerFormManager | clear |'
        '\n name: ${nameFieldCubit.state.value}'
        '\n phone: ${phoneFieldCubit.state.value}'
        '\n address: ${addressFieldCubit.state.value}');
  }

  /// ------- Get DeliveryCustomerEntity from form -------
  DeliveryCustomerEntity? getDeliveryCustomerEntity({
    String? deliveryHistoryId,
  }) {
    // Validation is only required if creating a new deliveryHistory
    final bool isCreating = deliveryHistoryId == null;

    if (!validate(isCreating: isCreating)) return null;

    return DeliveryCustomerEntity(
      customerId: deliveryHistoryId,
      name: name,
      phone: phone,
      location: location,
      address: address,
    );
  }
}
