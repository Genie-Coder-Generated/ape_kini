import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:selling_unit_revenue/constants/selling_unit_revenue_di_keys.dart';
import 'package:selling_unit_revenue/applications/managers/selling_unit_revenue_form_manager.dart';

void registerSellingUnitRevenueFormFieldsGetItDI() {
  // 🎯 SellingUnitRevenue Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PositiveNumberValidator>(),
    ),
    instanceName: SellingUnitRevenueDIKeys.quantitySoldFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PositiveNumberValidator>(),
    ),
    instanceName: SellingUnitRevenueDIKeys.revenueFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SellingUnitRevenueDIKeys.profitFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: SellingUnitRevenueDIKeys.dateFieldCubit,
  );

  // 🛠 Managers
  // 📋 SellingUnitRevenue Form Manager
  sl.registerLazySingleton<SellingUnitRevenueFormManager>(
    () => SellingUnitRevenueFormManager(
      quantitySoldFieldCubit: sl<TextFieldCubit>(
          instanceName: SellingUnitRevenueDIKeys.quantitySoldFieldCubit),
      revenueFieldCubit: sl<TextFieldCubit>(
          instanceName: SellingUnitRevenueDIKeys.revenueFieldCubit),
      profitFieldCubit: sl<TextFieldCubit>(
          instanceName: SellingUnitRevenueDIKeys.profitFieldCubit),
      dateFieldCubit: sl<DateTimeCubit>(
          instanceName: SellingUnitRevenueDIKeys.dateFieldCubit),
    ),
  );
}
