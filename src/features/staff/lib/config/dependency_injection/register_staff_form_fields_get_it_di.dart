import 'package:staff/data/enums/staff_role.dart';

import 'package:staff/data/enums/employment_status.dart';

import 'package:staff/data/enums/working_status.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:staff/constants/staff_di_keys.dart';
import 'package:staff/applications/managers/staff_form_manager.dart';

import 'package:common/applications/managers/address_form_manager.dart';

import 'package:staff/applications/managers/access_permission_form_manager.dart';

void registerStaffFormFieldsGetItDI() {
  // 🎯 Staff Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: StaffDIKeys.imgUrlFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: StaffDIKeys.nameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<EmailValidator>(),
    ),
    instanceName: StaffDIKeys.emailFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PhoneNumberValidator>(),
    ),
    instanceName: StaffDIKeys.phoneFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: StaffDIKeys.ratingFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: StaffDIKeys.isOnlineSwitchCubit,
  );

  sl.registerFactory<EnumOptionCubit<StaffRole>>(
    () => EnumOptionCubit<StaffRole>(),
    instanceName: StaffDIKeys.staffRoleFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<EmploymentStatus>>(
    () => EnumOptionCubit<EmploymentStatus>(),
    instanceName: StaffDIKeys.employmentStatusFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<WorkingStatus>>(
    () => EnumOptionCubit<WorkingStatus>(),
    instanceName: StaffDIKeys.workingStatusFieldCubit,
  );

  // 🛠 Managers
  // 📋 Staff Form Manager
  sl.registerLazySingleton<StaffFormManager>(
    () => StaffFormManager(
      imgUrlFieldCubit:
          sl<ImageFieldCubit>(instanceName: StaffDIKeys.imgUrlFieldCubit),
      nameFieldCubit:
          sl<TextFieldCubit>(instanceName: StaffDIKeys.nameFieldCubit),
      emailFieldCubit:
          sl<TextFieldCubit>(instanceName: StaffDIKeys.emailFieldCubit),
      phoneFieldCubit:
          sl<TextFieldCubit>(instanceName: StaffDIKeys.phoneFieldCubit),
      ratingFieldCubit:
          sl<TextFieldCubit>(instanceName: StaffDIKeys.ratingFieldCubit),
      isOnlineSwitchCubit:
          sl<SwitchCubit>(instanceName: StaffDIKeys.isOnlineSwitchCubit),
      addressFormManager: sl<AddressFormManager>(),
      accessPermissionFormManager: sl<AccessPermissionFormManager>(),
      staffRoleFieldCubit: sl<EnumOptionCubit<StaffRole>>(
        instanceName: StaffDIKeys.staffRoleFieldCubit,
      ),
      employmentStatusFieldCubit: sl<EnumOptionCubit<EmploymentStatus>>(
        instanceName: StaffDIKeys.employmentStatusFieldCubit,
      ),
      workingStatusFieldCubit: sl<EnumOptionCubit<WorkingStatus>>(
        instanceName: StaffDIKeys.workingStatusFieldCubit,
      ),
    ),
  );
}
