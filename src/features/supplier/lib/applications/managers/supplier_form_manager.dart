import 'package:supplier/domain/entities/supplier_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:common/applications/managers/address_form_manager.dart';

class SupplierFormManager {
  SupplierFormManager({
    required this.nameFieldCubit,
    required this.companyNameFieldCubit,
    required this.companyAddressFormManager,
  });

  // ------- Declare Fields -------

  final TextFieldCubit nameFieldCubit;

  final TextFieldCubit companyNameFieldCubit;

  final AddressFormManager companyAddressFormManager;

  // ------- Getters -------

  TextFieldCubit get nameCubit => nameFieldCubit;

  TextFieldCubit get companyNameCubit => companyNameFieldCubit;

  AddressFormManager get companyAddressManager => companyAddressFormManager;

  // ------- Value getters -------

  String? get name => nameFieldCubit.state.value;

  String? get companyName => companyNameFieldCubit.state.value;

  AddressEntity? get companyAddress =>
      companyAddressFormManager.getAddressEntity();

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      companyAddressFormManager.validate(isCreating: isCreating),
    ];

    return errors.every((error) => error == true);
  }

  // ------- Clear all -------
  void clear() {
    nameFieldCubit.clear();

    companyNameFieldCubit.clear();

    companyAddressFormManager.clear();

    debugPrint('SupplierFormManager | clear |'
        '\n name: ${nameFieldCubit.state.value}'
        '\n companyName: ${companyNameFieldCubit.state.value}');
  }

  /// ------- Get SupplierEntity from form -------
  SupplierEntity? getSupplierEntity({
    String? supplierId,
  }) {
    // Validation is only required if creating a new supplier
    final bool isCreating = supplierId == null;

    if (!validate(isCreating: isCreating)) return null;

    return SupplierEntity(
      name: name,
      companyName: companyName,
      companyAddress: companyAddress,
    );
  }
}
