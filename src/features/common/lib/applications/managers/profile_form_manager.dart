import 'package:common/domain/entities/profile_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:common/applications/managers/address_form_manager.dart';

import 'package:cross_file/cross_file.dart';

class ProfileFormManager {
  ProfileFormManager({
    required this.imgUrlFieldCubit,
    required this.nameFieldCubit,
    required this.phoneFieldCubit,
    required this.addressFormManager,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit imgUrlFieldCubit;

  final TextFieldCubit nameFieldCubit;

  final TextFieldCubit phoneFieldCubit;

  final AddressFormManager addressFormManager;

  // ------- Getters -------

  ImageFieldCubit get imgUrlCubit => imgUrlFieldCubit;

  TextFieldCubit get nameCubit => nameFieldCubit;

  TextFieldCubit get phoneCubit => phoneFieldCubit;

  AddressFormManager get addressManager => addressFormManager;

  // ------- Value getters -------

  String? get imgUrl => imgUrlFieldCubit.state.imageUrl;
  XFile? get imgUrlPickedFile => imgUrlFieldCubit.state.pickedFile;

  String? get name => nameFieldCubit.state.value;

  String? get phone => phoneFieldCubit.state.value;

  AddressEntity? get address => addressFormManager.getAddressEntity();

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      addressFormManager.validate(isCreating: isCreating),
    ];

    return errors.every((error) => error == true);
  }

  // ------- Clear all -------
  void clear() {
    imgUrlFieldCubit.clear();

    nameFieldCubit.clear();

    phoneFieldCubit.clear();

    addressFormManager.clear();

    debugPrint('ProfileFormManager | clear |'
        '\n imgUrlPickedFile: ${imgUrlFieldCubit.state.pickedFile?.path}'
        '\n name: ${nameFieldCubit.state.value}'
        '\n phone: ${phoneFieldCubit.state.value}');
  }

  /// ------- Get ProfileEntity from form -------
  ProfileEntity? getProfileEntity({
    String? commonId,
  }) {
    // Validation is only required if creating a new common
    final bool isCreating = commonId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ProfileEntity(
      id: commonId,
      imgUrl: imgUrl,
      name: name,
      phone: phone,
      address: address,
    );
  }
}
