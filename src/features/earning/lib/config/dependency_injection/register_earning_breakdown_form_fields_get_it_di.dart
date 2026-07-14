import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:earning/constants/earning_breakdown_di_keys.dart';
import 'package:earning/applications/managers/earning_breakdown_form_manager.dart';

void registerEarningBreakdownFormFieldsGetItDI() {
  // 🎯 EarningBreakdown Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: EarningBreakdownDIKeys.baseAmountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: EarningBreakdownDIKeys.bonusAmountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: EarningBreakdownDIKeys.tipAmountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: EarningBreakdownDIKeys.penaltyAmountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: EarningBreakdownDIKeys.netAmountFieldCubit,
  );

  // 🛠 Managers
  // 📋 EarningBreakdown Form Manager
  sl.registerLazySingleton<EarningBreakdownFormManager>(
    () => EarningBreakdownFormManager(
      baseAmountFieldCubit: sl<TextFieldCubit>(
          instanceName: EarningBreakdownDIKeys.baseAmountFieldCubit),
      bonusAmountFieldCubit: sl<TextFieldCubit>(
          instanceName: EarningBreakdownDIKeys.bonusAmountFieldCubit),
      tipAmountFieldCubit: sl<TextFieldCubit>(
          instanceName: EarningBreakdownDIKeys.tipAmountFieldCubit),
      penaltyAmountFieldCubit: sl<TextFieldCubit>(
          instanceName: EarningBreakdownDIKeys.penaltyAmountFieldCubit),
      netAmountFieldCubit: sl<TextFieldCubit>(
          instanceName: EarningBreakdownDIKeys.netAmountFieldCubit),
    ),
  );
}
