import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:delivery_item/constants/delivery_item_di_keys.dart';
import 'package:delivery_item/applications/managers/delivery_item_form_manager.dart';

void registerDeliveryItemFormFieldsGetItDI() {
  // 🎯 DeliveryItem Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PositiveNumberValidator>(),
    ),
    instanceName: DeliveryItemDIKeys.deliveredQtyFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: DeliveryItemDIKeys.isReturnSwitchCubit,
  );

  // 🛠 Managers
  // 📋 DeliveryItem Form Manager
  sl.registerLazySingleton<DeliveryItemFormManager>(
    () => DeliveryItemFormManager(
      deliveredQtyFieldCubit: sl<TextFieldCubit>(
          instanceName: DeliveryItemDIKeys.deliveredQtyFieldCubit),
      isReturnSwitchCubit:
          sl<SwitchCubit>(instanceName: DeliveryItemDIKeys.isReturnSwitchCubit),
    ),
  );
}
