import 'package:branch/data/enums/branch_status.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:branch/constants/branch_di_keys.dart';
import 'package:branch/applications/managers/branch_form_manager.dart';

import 'package:common/applications/managers/address_form_manager.dart';

import 'package:branch/applications/managers/operating_hours_form_manager.dart';

void registerBranchFormFieldsGetItDI() {
  // 🎯 Branch Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: BranchDIKeys.branchNameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: BranchDIKeys.branchCodeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: BranchDIKeys.phoneFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: BranchDIKeys.isMainBranchSwitchCubit,
  );

  sl.registerFactory<EnumOptionCubit<BranchStatus>>(
    () => EnumOptionCubit<BranchStatus>(),
    instanceName: BranchDIKeys.statusFieldCubit,
  );

  // 🛠 Managers
  // 📋 Branch Form Manager
  sl.registerLazySingleton<BranchFormManager>(
    () => BranchFormManager(
      branchNameFieldCubit:
          sl<TextFieldCubit>(instanceName: BranchDIKeys.branchNameFieldCubit),
      branchCodeFieldCubit:
          sl<TextFieldCubit>(instanceName: BranchDIKeys.branchCodeFieldCubit),
      phoneFieldCubit:
          sl<TextFieldCubit>(instanceName: BranchDIKeys.phoneFieldCubit),
      isMainBranchSwitchCubit:
          sl<SwitchCubit>(instanceName: BranchDIKeys.isMainBranchSwitchCubit),
      addressFormManager: sl<AddressFormManager>(),
      operatingHoursFormManager: sl<OperatingHoursFormManager>(),
      statusFieldCubit: sl<EnumOptionCubit<BranchStatus>>(
        instanceName: BranchDIKeys.statusFieldCubit,
      ),
    ),
  );
}
