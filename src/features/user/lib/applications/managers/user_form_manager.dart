import 'package:user/data/enums/user_type.dart';

import 'package:user/domain/entities/user_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:common/applications/managers/address_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:location_reader/location_reader.dart';

import 'package:cross_file/cross_file.dart';

class UserFormManager {
  UserFormManager({
    required this.avatarUrlFieldCubit,
    required this.nameFieldCubit,
    required this.preferredLanguageFieldCubit,
    required this.emailFieldCubit,
    required this.mobileFieldCubit,
    required this.totalPurchasesFieldCubit,
    required this.totalSalesFieldCubit,
    required this.isActiveSwitchCubit,
    required this.isBlockedSwitchCubit,
    required this.locationPickerCubit,
    required this.addressFormManager,
    required this.userTypeFieldCubit,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit avatarUrlFieldCubit;

  final TextFieldCubit nameFieldCubit;

  final TextFieldCubit preferredLanguageFieldCubit;

  final TextFieldCubit emailFieldCubit;

  final TextFieldCubit mobileFieldCubit;

  final TextFieldCubit totalPurchasesFieldCubit;

  final TextFieldCubit totalSalesFieldCubit;

  final SwitchCubit isActiveSwitchCubit;

  final SwitchCubit isBlockedSwitchCubit;

  final LocationPickerCubit locationPickerCubit;

  final AddressFormManager addressFormManager;

  final EnumOptionCubit<UserType> userTypeFieldCubit;

  // ------- Getters -------

  ImageFieldCubit get avatarUrlCubit => avatarUrlFieldCubit;

  TextFieldCubit get nameCubit => nameFieldCubit;

  TextFieldCubit get preferredLanguageCubit => preferredLanguageFieldCubit;

  TextFieldCubit get emailCubit => emailFieldCubit;

  TextFieldCubit get mobileCubit => mobileFieldCubit;

  TextFieldCubit get totalPurchasesCubit => totalPurchasesFieldCubit;

  TextFieldCubit get totalSalesCubit => totalSalesFieldCubit;

  SwitchCubit get isActiveCubit => isActiveSwitchCubit;

  SwitchCubit get isBlockedCubit => isBlockedSwitchCubit;

  LocationPickerCubit get locationCubit => locationPickerCubit;

  AddressFormManager get addressManager => addressFormManager;

  EnumOptionCubit<UserType> get userTypeCubit => userTypeFieldCubit;

  // ------- Value getters -------

  String? get avatarUrl => avatarUrlFieldCubit.state.imageUrl;
  XFile? get avatarUrlPickedFile => avatarUrlFieldCubit.state.pickedFile;

  String? get name => nameFieldCubit.state.value;

  String? get preferredLanguage => preferredLanguageFieldCubit.state.value;

  String? get email => emailFieldCubit.state.value;

  String? get mobile => mobileFieldCubit.state.value;

  double? get totalPurchases =>
      totalPurchasesFieldCubit.state.value?.toDouble();

  double? get totalSales => totalSalesFieldCubit.state.value?.toDouble();

  bool? get isActive => isActiveSwitchCubit.state.value;

  bool? get isBlocked => isBlockedSwitchCubit.state.value;

  LocationEntity? get location => locationPickerCubit.state.locationEntity;

  AddressEntity? get address => addressFormManager.getAddressEntity();

  UserType? get userType => userTypeFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      nameFieldCubit.validate(force: isCreating),
      emailFieldCubit.validate(force: isCreating),
      mobileFieldCubit.validate(force: isCreating),
      addressFormManager.validate(isCreating: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    avatarUrlFieldCubit.clear();

    nameFieldCubit.clear();

    preferredLanguageFieldCubit.clear();

    emailFieldCubit.clear();

    mobileFieldCubit.clear();

    totalPurchasesFieldCubit.clear();

    totalSalesFieldCubit.clear();

    isActiveSwitchCubit.clear();

    isBlockedSwitchCubit.clear();

    locationPickerCubit.clear();

    addressFormManager.clear();

    userTypeFieldCubit.unSelectOption();

    debugPrint('UserFormManager | clear |'
        '\n avatarUrlPickedFile: ${avatarUrlFieldCubit.state.pickedFile?.path}'
        '\n name: ${nameFieldCubit.state.value}'
        '\n preferredLanguage: ${preferredLanguageFieldCubit.state.value}'
        '\n email: ${emailFieldCubit.state.value}'
        '\n mobile: ${mobileFieldCubit.state.value}'
        '\n totalPurchases: ${totalPurchasesFieldCubit.state.value}'
        '\n totalSales: ${totalSalesFieldCubit.state.value}'
        '\n isActive: ${isActiveSwitchCubit.state.value}'
        '\n isBlocked: ${isBlockedSwitchCubit.state.value}'
        '\n userType: ${userTypeFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get UserEntity from form -------
  UserEntity? getUserEntity({
    String? userId,
  }) {
    // Validation is only required if creating a new user
    final bool isCreating = userId == null;

    if (!validate(isCreating: isCreating)) return null;

    return UserEntity(
      uid: userId,
      avatarUrl: avatarUrl,
      name: name,
      preferredLanguage: preferredLanguage,
      email: email,
      mobile: mobile,
      totalPurchases: totalPurchases,
      totalSales: totalSales,
      isActive: isActive,
      isBlocked: isBlocked,
      location: location,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      address: address,
      userType: userType,
    );
  }
}
