import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:delivery_history/constants/delivery_item_di_keys.dart';
import 'package:delivery_history/applications/managers/delivery_item_form_manager.dart';

void registerDeliveryItemFormFieldsGetItDI() {
  // 🎯 DeliveryItem Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryItemDIKeys.productNameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryItemDIKeys.unitFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryItemDIKeys.quantityFieldCubit,
  );

  // 🛠 Managers
  // 📋 DeliveryItem Form Manager
  sl.registerLazySingleton<DeliveryItemFormManager>(
    () => DeliveryItemFormManager(
      productNameFieldCubit: sl<TextFieldCubit>(
          instanceName: DeliveryItemDIKeys.productNameFieldCubit),
      unitFieldCubit:
          sl<TextFieldCubit>(instanceName: DeliveryItemDIKeys.unitFieldCubit),
      quantityFieldCubit: sl<TextFieldCubit>(
          instanceName: DeliveryItemDIKeys.quantityFieldCubit),
    ),
  );
}
