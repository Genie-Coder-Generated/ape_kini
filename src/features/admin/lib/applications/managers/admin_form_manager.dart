import 'package:admin/domain/entities/admin_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:common/applications/managers/address_form_manager.dart';

import 'package:cross_file/cross_file.dart';

class AdminFormManager {
  AdminFormManager({
    required this.imgUrlFieldCubit,
    required this.nameFieldCubit,
    required this.phoneFieldCubit,
    required this.isAvailableSwitchCubit,
    required this.addressFormManager,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit imgUrlFieldCubit;

  final TextFieldCubit nameFieldCubit;

  final TextFieldCubit phoneFieldCubit;

  final SwitchCubit isAvailableSwitchCubit;

  final AddressFormManager addressFormManager;

  // ------- Getters -------

  ImageFieldCubit get imgUrlCubit => imgUrlFieldCubit;

  TextFieldCubit get nameCubit => nameFieldCubit;

  TextFieldCubit get phoneCubit => phoneFieldCubit;

  SwitchCubit get isAvailableCubit => isAvailableSwitchCubit;

  AddressFormManager get addressManager => addressFormManager;

  // ------- Value getters -------

  String? get imgUrl => imgUrlFieldCubit.state.imageUrl;
  XFile? get imgUrlPickedFile => imgUrlFieldCubit.state.pickedFile;

  String? get name => nameFieldCubit.state.value;

  String? get phone => phoneFieldCubit.state.value;

  bool? get isAvailable => isAvailableSwitchCubit.state.value;

  AddressEntity? get address => addressFormManager.getAddressEntity();

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      nameFieldCubit.validate(force: isCreating),
      phoneFieldCubit.validate(force: isCreating),
      addressFormManager.validate(isCreating: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    imgUrlFieldCubit.clear();

    nameFieldCubit.clear();

    phoneFieldCubit.clear();

    isAvailableSwitchCubit.clear();

    addressFormManager.clear();

    debugPrint('AdminFormManager | clear |'
        '\n imgUrlPickedFile: ${imgUrlFieldCubit.state.pickedFile?.path}'
        '\n name: ${nameFieldCubit.state.value}'
        '\n phone: ${phoneFieldCubit.state.value}'
        '\n isAvailable: ${isAvailableSwitchCubit.state.value}');
  }

  /// ------- Get AdminEntity from form -------
  AdminEntity? getAdminEntity({
    String? adminId,
  }) {
    // Validation is only required if creating a new admin
    final bool isCreating = adminId == null;

    if (!validate(isCreating: isCreating)) return null;

    return AdminEntity(
      id: adminId,
      imgUrl: imgUrl,
      name: name,
      phone: phone,
      isAvailable: isAvailable,
      cratedAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      address: address,
    );
  }
}
