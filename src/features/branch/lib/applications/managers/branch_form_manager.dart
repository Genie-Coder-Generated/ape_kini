import 'package:branch/data/enums/branch_status.dart';

import 'package:branch/domain/entities/branch_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:common/applications/managers/address_form_manager.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:branch/domain/entities/operating_hours_entity.dart';

import 'package:branch/applications/managers/operating_hours_form_manager.dart';

class BranchFormManager {
  BranchFormManager({
    required this.branchNameFieldCubit,
    required this.branchCodeFieldCubit,
    required this.phoneFieldCubit,
    required this.isMainBranchSwitchCubit,
    required this.addressFormManager,
    required this.operatingHoursFormManager,
    required this.statusFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit branchNameFieldCubit;

  final TextFieldCubit branchCodeFieldCubit;

  final TextFieldCubit phoneFieldCubit;

  final SwitchCubit isMainBranchSwitchCubit;

  final AddressFormManager addressFormManager;

  final OperatingHoursFormManager operatingHoursFormManager;

  final EnumOptionCubit<BranchStatus> statusFieldCubit;

  // ------- Getters -------

  TextFieldCubit get branchNameCubit => branchNameFieldCubit;

  TextFieldCubit get branchCodeCubit => branchCodeFieldCubit;

  TextFieldCubit get phoneCubit => phoneFieldCubit;

  SwitchCubit get isMainBranchCubit => isMainBranchSwitchCubit;

  AddressFormManager get addressManager => addressFormManager;

  OperatingHoursFormManager get operatingHoursManager =>
      operatingHoursFormManager;

  EnumOptionCubit<BranchStatus> get statusCubit => statusFieldCubit;

  // ------- Value getters -------

  String? get branchName => branchNameFieldCubit.state.value;

  String? get branchCode => branchCodeFieldCubit.state.value;

  String? get phone => phoneFieldCubit.state.value;

  bool? get isMainBranch => isMainBranchSwitchCubit.state.value;

  AddressEntity? get address => addressFormManager.getAddressEntity();

  OperatingHoursEntity? get operatingHours =>
      operatingHoursFormManager.getOperatingHoursEntity();

  BranchStatus? get status => statusFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      branchNameFieldCubit.validate(force: isCreating),
      addressFormManager.validate(isCreating: isCreating),
      operatingHoursFormManager.validate(isCreating: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    branchNameFieldCubit.clear();

    branchCodeFieldCubit.clear();

    phoneFieldCubit.clear();

    isMainBranchSwitchCubit.clear();

    addressFormManager.clear();

    operatingHoursFormManager.clear();

    statusFieldCubit.unSelectOption();

    debugPrint('BranchFormManager | clear |'
        '\n branchName: ${branchNameFieldCubit.state.value}'
        '\n branchCode: ${branchCodeFieldCubit.state.value}'
        '\n phone: ${phoneFieldCubit.state.value}'
        '\n isMainBranch: ${isMainBranchSwitchCubit.state.value}'
        '\n status: ${statusFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get BranchEntity from form -------
  BranchEntity? getBranchEntity({
    String? branchId,
  }) {
    // Validation is only required if creating a new branch
    final bool isCreating = branchId == null;

    if (!validate(isCreating: isCreating)) return null;

    return BranchEntity(
      id: branchId,
      branchName: branchName,
      branchCode: branchCode,
      phone: phone,
      isMainBranch: isMainBranch,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      address: address,
      operatingHours: operatingHours,
      status: status,
    );
  }
}
