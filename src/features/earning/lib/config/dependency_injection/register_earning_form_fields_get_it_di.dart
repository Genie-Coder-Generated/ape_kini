import 'package:earning/data/enums/earning_type.dart';

import 'package:earning/data/enums/earning_status.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:earning/constants/earning_di_keys.dart';
import 'package:earning/applications/managers/earning_form_manager.dart';

void registerEarningFormFieldsGetItDI() {
  // 🎯 Earning Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: EarningDIKeys.amountFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: EarningDIKeys.processedAtFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<EarningType>>(
    () => EnumOptionCubit<EarningType>(),
    instanceName: EarningDIKeys.earningTypeFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<EarningStatus>>(
    () => EnumOptionCubit<EarningStatus>(),
    instanceName: EarningDIKeys.statusFieldCubit,
  );

  // 🛠 Managers
  // 📋 Earning Form Manager
  sl.registerLazySingleton<EarningFormManager>(
    () => EarningFormManager(
      amountFieldCubit:
          sl<TextFieldCubit>(instanceName: EarningDIKeys.amountFieldCubit),
      processedAtFieldCubit:
          sl<DateTimeCubit>(instanceName: EarningDIKeys.processedAtFieldCubit),
      earningTypeFieldCubit: sl<EnumOptionCubit<EarningType>>(
        instanceName: EarningDIKeys.earningTypeFieldCubit,
      ),
      statusFieldCubit: sl<EnumOptionCubit<EarningStatus>>(
        instanceName: EarningDIKeys.statusFieldCubit,
      ),
    ),
  );
}
