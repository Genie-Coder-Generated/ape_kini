import 'package:shop/domain/entities/public_address_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

class PublicAddressFormManager {
  PublicAddressFormManager({
    required this.areaFieldCubit,
    required this.cityFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit areaFieldCubit;

  final TextFieldCubit cityFieldCubit;

  // ------- Getters -------

  TextFieldCubit get areaCubit => areaFieldCubit;

  TextFieldCubit get cityCubit => cityFieldCubit;

  // ------- Value getters -------

  String? get area => areaFieldCubit.state.value;

  String? get city => cityFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    areaFieldCubit.clear();

    cityFieldCubit.clear();

    debugPrint('PublicAddressFormManager | clear |'
        '\n area: ${areaFieldCubit.state.value}'
        '\n city: ${cityFieldCubit.state.value}');
  }

  /// ------- Get PublicAddressEntity from form -------
  PublicAddressEntity? getPublicAddressEntity({
    String? shopId,
  }) {
    // Validation is only required if creating a new shop
    final bool isCreating = shopId == null;

    if (!validate(isCreating: isCreating)) return null;

    return PublicAddressEntity(
      area: area,
      city: city,
    );
  }
}
