import 'package:staff/data/enums/staff_role.dart';

import 'package:staff/data/enums/employment_status.dart';

import 'package:staff/data/enums/working_status.dart';

import 'package:staff/domain/entities/staff_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:common/applications/managers/address_form_manager.dart';

import 'package:staff/domain/entities/access_permission_entity.dart';

import 'package:staff/applications/managers/access_permission_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:cross_file/cross_file.dart';

class StaffFormManager {
  StaffFormManager({
    required this.imgUrlFieldCubit,
    required this.nameFieldCubit,
    required this.emailFieldCubit,
    required this.phoneFieldCubit,
    required this.ratingFieldCubit,
    required this.isOnlineSwitchCubit,
    required this.addressFormManager,
    required this.accessPermissionFormManager,
    required this.staffRoleFieldCubit,
    required this.employmentStatusFieldCubit,
    required this.workingStatusFieldCubit,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit imgUrlFieldCubit;

  final TextFieldCubit nameFieldCubit;

  final TextFieldCubit emailFieldCubit;

  final TextFieldCubit phoneFieldCubit;

  final TextFieldCubit ratingFieldCubit;

  final SwitchCubit isOnlineSwitchCubit;

  final AddressFormManager addressFormManager;

  final AccessPermissionFormManager accessPermissionFormManager;

  final EnumOptionCubit<StaffRole> staffRoleFieldCubit;

  final EnumOptionCubit<EmploymentStatus> employmentStatusFieldCubit;

  final EnumOptionCubit<WorkingStatus> workingStatusFieldCubit;

  // ------- Getters -------

  ImageFieldCubit get imgUrlCubit => imgUrlFieldCubit;

  TextFieldCubit get nameCubit => nameFieldCubit;

  TextFieldCubit get emailCubit => emailFieldCubit;

  TextFieldCubit get phoneCubit => phoneFieldCubit;

  TextFieldCubit get ratingCubit => ratingFieldCubit;

  SwitchCubit get isOnlineCubit => isOnlineSwitchCubit;

  AddressFormManager get addressManager => addressFormManager;

  AccessPermissionFormManager get accessPermissionManager =>
      accessPermissionFormManager;

  EnumOptionCubit<StaffRole> get staffRoleCubit => staffRoleFieldCubit;

  EnumOptionCubit<EmploymentStatus> get employmentStatusCubit =>
      employmentStatusFieldCubit;

  EnumOptionCubit<WorkingStatus> get workingStatusCubit =>
      workingStatusFieldCubit;

  // ------- Value getters -------

  String? get imgUrl => imgUrlFieldCubit.state.imageUrl;
  XFile? get imgUrlPickedFile => imgUrlFieldCubit.state.pickedFile;

  String? get name => nameFieldCubit.state.value;

  String? get email => emailFieldCubit.state.value;

  String? get phone => phoneFieldCubit.state.value;

  double? get rating => ratingFieldCubit.state.value?.toDouble();

  bool? get isOnline => isOnlineSwitchCubit.state.value;

  AddressEntity? get address => addressFormManager.getAddressEntity();

  AccessPermissionEntity? get accessPermission =>
      accessPermissionFormManager.getAccessPermissionEntity();

  StaffRole? get staffRole => staffRoleFieldCubit.state.selectedOption?.type;

  EmploymentStatus? get employmentStatus =>
      employmentStatusFieldCubit.state.selectedOption?.type;

  WorkingStatus? get workingStatus =>
      workingStatusFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      imgUrlFieldCubit.validate(force: isCreating),
      nameFieldCubit.validate(force: isCreating),
      emailFieldCubit.validate(force: isCreating),
      phoneFieldCubit.validate(force: isCreating),
      addressFormManager.validate(isCreating: isCreating),
      accessPermissionFormManager.validate(isCreating: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    imgUrlFieldCubit.clear();

    nameFieldCubit.clear();

    emailFieldCubit.clear();

    phoneFieldCubit.clear();

    ratingFieldCubit.clear();

    isOnlineSwitchCubit.clear();

    addressFormManager.clear();

    accessPermissionFormManager.clear();

    staffRoleFieldCubit.unSelectOption();

    employmentStatusFieldCubit.unSelectOption();

    workingStatusFieldCubit.unSelectOption();

    debugPrint('StaffFormManager | clear |'
        '\n imgUrlPickedFile: ${imgUrlFieldCubit.state.pickedFile?.path}'
        '\n name: ${nameFieldCubit.state.value}'
        '\n email: ${emailFieldCubit.state.value}'
        '\n phone: ${phoneFieldCubit.state.value}'
        '\n rating: ${ratingFieldCubit.state.value}'
        '\n isOnline: ${isOnlineSwitchCubit.state.value}'
        '\n staffRole: ${staffRoleFieldCubit.state.selectedOption?.type?.name}'
        '\n employmentStatus: ${employmentStatusFieldCubit.state.selectedOption?.type?.name}'
        '\n workingStatus: ${workingStatusFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get StaffEntity from form -------
  StaffEntity? getStaffEntity({
    String? staffId,
  }) {
    // Validation is only required if creating a new staff
    final bool isCreating = staffId == null;

    if (!validate(isCreating: isCreating)) return null;

    return StaffEntity(
      id: staffId,
      userId: staffId,
      imgUrl: imgUrl,
      name: name,
      email: email,
      phone: phone,
      rating: rating,
      isOnline: isOnline,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      address: address,
      accessPermission: accessPermission,
      staffRole: staffRole,
      employmentStatus: employmentStatus,
      workingStatus: workingStatus,
    );
  }
}
