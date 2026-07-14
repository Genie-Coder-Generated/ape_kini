import 'package:common/domain/entities/address_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:location_reader/location_reader.dart';

class AddressFormManager {
  AddressFormManager({
    required this.locationPickerCubit,
    required this.streetFieldCubit,
    required this.cityFieldCubit,
    required this.stateFieldCubit,
    required this.areaFieldCubit,
    required this.postalCodeFieldCubit,
    required this.countryFieldCubit,
  });

  // ------- Declare Fields -------

  final LocationPickerCubit locationPickerCubit;

  final TextFieldCubit streetFieldCubit;

  final TextFieldCubit cityFieldCubit;

  final TextFieldCubit stateFieldCubit;

  final TextFieldCubit areaFieldCubit;

  final TextFieldCubit postalCodeFieldCubit;

  final TextFieldCubit countryFieldCubit;

  // ------- Getters -------

  LocationPickerCubit get locationCubit => locationPickerCubit;

  TextFieldCubit get streetCubit => streetFieldCubit;

  TextFieldCubit get cityCubit => cityFieldCubit;

  TextFieldCubit get stateCubit => stateFieldCubit;

  TextFieldCubit get areaCubit => areaFieldCubit;

  TextFieldCubit get postalCodeCubit => postalCodeFieldCubit;

  TextFieldCubit get countryCubit => countryFieldCubit;

  // ------- Value getters -------

  LocationEntity? get location => locationPickerCubit.state.locationEntity;

  String? get street => streetFieldCubit.state.value;

  String? get city => cityFieldCubit.state.value;

  String? get state => stateFieldCubit.state.value;

  String? get area => areaFieldCubit.state.value;

  String? get postalCode => postalCodeFieldCubit.state.value;

  String? get country => countryFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    locationPickerCubit.clear();

    streetFieldCubit.clear();

    cityFieldCubit.clear();

    stateFieldCubit.clear();

    areaFieldCubit.clear();

    postalCodeFieldCubit.clear();

    countryFieldCubit.clear();

    debugPrint('AddressFormManager | clear |'
        '\n street: ${streetFieldCubit.state.value}'
        '\n city: ${cityFieldCubit.state.value}'
        '\n state: ${stateFieldCubit.state.value}'
        '\n area: ${areaFieldCubit.state.value}'
        '\n postalCode: ${postalCodeFieldCubit.state.value}'
        '\n country: ${countryFieldCubit.state.value}');
  }

  /// ------- Get AddressEntity from form -------
  AddressEntity? getAddressEntity({
    String? commonId,
  }) {
    // Validation is only required if creating a new common
    final bool isCreating = commonId == null;

    if (!validate(isCreating: isCreating)) return null;

    return AddressEntity(
      id: commonId,
      location: location,
      street: street,
      city: city,
      state: state,
      area: area,
      postalCode: postalCode,
      country: country,
    );
  }
}
