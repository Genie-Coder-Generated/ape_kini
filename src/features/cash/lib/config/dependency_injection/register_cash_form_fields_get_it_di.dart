import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:cash/constants/cash_di_keys.dart';
import 'package:cash/applications/managers/cash_form_manager.dart';

void registerCashFormFieldsGetItDI() {
  // 🎯 Cash Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CashDIKeys.notesFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PositiveNumberValidator>(),
    ),
    instanceName: CashDIKeys.closingBalanceFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: CashDIKeys.dateFieldCubit,
  );

  // 🛠 Managers
  // 📋 Cash Form Manager
  sl.registerLazySingleton<CashFormManager>(
    () => CashFormManager(
      notesFieldCubit:
          sl<TextFieldCubit>(instanceName: CashDIKeys.notesFieldCubit),
      closingBalanceFieldCubit:
          sl<TextFieldCubit>(instanceName: CashDIKeys.closingBalanceFieldCubit),
      dateFieldCubit:
          sl<DateTimeCubit>(instanceName: CashDIKeys.dateFieldCubit),
    ),
  );
}
