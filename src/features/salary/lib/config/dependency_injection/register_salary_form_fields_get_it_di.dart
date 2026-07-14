import 'package:salary/data/enums/salary_status.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:salary/constants/salary_di_keys.dart';
import 'package:salary/applications/managers/salary_form_manager.dart';

void registerSalaryFormFieldsGetItDI() {
  // 🎯 Salary Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SalaryDIKeys.totalSalaryFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SalaryDIKeys.salaryMonthFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PositiveNumberValidator>(),
    ),
    instanceName: SalaryDIKeys.baseSalaryFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SalaryDIKeys.bonusFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SalaryDIKeys.deductionFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<SalaryStatus>>(
    () => EnumOptionCubit<SalaryStatus>(),
    instanceName: SalaryDIKeys.salaryStatusFieldCubit,
  );

  // 🛠 Managers
  // 📋 Salary Form Manager
  sl.registerLazySingleton<SalaryFormManager>(
    () => SalaryFormManager(
      totalSalaryFieldCubit:
          sl<TextFieldCubit>(instanceName: SalaryDIKeys.totalSalaryFieldCubit),
      salaryMonthFieldCubit:
          sl<TextFieldCubit>(instanceName: SalaryDIKeys.salaryMonthFieldCubit),
      baseSalaryFieldCubit:
          sl<TextFieldCubit>(instanceName: SalaryDIKeys.baseSalaryFieldCubit),
      bonusFieldCubit:
          sl<TextFieldCubit>(instanceName: SalaryDIKeys.bonusFieldCubit),
      deductionFieldCubit:
          sl<TextFieldCubit>(instanceName: SalaryDIKeys.deductionFieldCubit),
      salaryStatusFieldCubit: sl<EnumOptionCubit<SalaryStatus>>(
        instanceName: SalaryDIKeys.salaryStatusFieldCubit,
      ),
    ),
  );
}
