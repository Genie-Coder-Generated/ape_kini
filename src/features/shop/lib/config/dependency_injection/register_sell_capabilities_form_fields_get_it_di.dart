import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:shop/constants/sell_capabilities_di_keys.dart';
import 'package:shop/applications/managers/sell_capabilities_form_manager.dart';

void registerSellCapabilitiesFormFieldsGetItDI() {
  // 🎯 SellCapabilities Form Field Cubits

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: SellCapabilitiesDIKeys.canSellRetailSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: SellCapabilitiesDIKeys.canSellWholesaleSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: SellCapabilitiesDIKeys.canSupplySwitchCubit,
  );

  // 🛠 Managers
  // 📋 SellCapabilities Form Manager
  sl.registerLazySingleton<SellCapabilitiesFormManager>(
    () => SellCapabilitiesFormManager(
      canSellRetailSwitchCubit: sl<SwitchCubit>(
          instanceName: SellCapabilitiesDIKeys.canSellRetailSwitchCubit),
      canSellWholesaleSwitchCubit: sl<SwitchCubit>(
          instanceName: SellCapabilitiesDIKeys.canSellWholesaleSwitchCubit),
      canSupplySwitchCubit: sl<SwitchCubit>(
          instanceName: SellCapabilitiesDIKeys.canSupplySwitchCubit),
    ),
  );
}
