import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:batch_loss/constants/supplier_return_di_keys.dart';
import 'package:batch_loss/applications/managers/supplier_return_form_manager.dart';

void registerSupplierReturnFormFieldsGetItDI() {
  // 🎯 SupplierReturn Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SupplierReturnDIKeys.returnedQuantityInBaseUnitFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SupplierReturnDIKeys.refundAmountExpectedFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SupplierReturnDIKeys.reasonFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: SupplierReturnDIKeys.acceptedBySupplierSwitchCubit,
  );

  // 🛠 Managers
  // 📋 SupplierReturn Form Manager
  sl.registerLazySingleton<SupplierReturnFormManager>(
    () => SupplierReturnFormManager(
      returnedQuantityInBaseUnitFieldCubit: sl<TextFieldCubit>(
          instanceName:
              SupplierReturnDIKeys.returnedQuantityInBaseUnitFieldCubit),
      refundAmountExpectedFieldCubit: sl<TextFieldCubit>(
          instanceName: SupplierReturnDIKeys.refundAmountExpectedFieldCubit),
      reasonFieldCubit: sl<TextFieldCubit>(
          instanceName: SupplierReturnDIKeys.reasonFieldCubit),
      acceptedBySupplierSwitchCubit: sl<SwitchCubit>(
          instanceName: SupplierReturnDIKeys.acceptedBySupplierSwitchCubit),
    ),
  );
}
