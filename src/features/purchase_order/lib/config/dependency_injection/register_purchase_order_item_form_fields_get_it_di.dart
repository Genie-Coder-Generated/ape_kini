import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:purchase_order/constants/purchase_order_item_di_keys.dart';
import 'package:purchase_order/applications/managers/purchase_order_item_form_manager.dart';

void registerPurchaseOrderItemFormFieldsGetItDI() {
  // 🎯 PurchaseOrderItem Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PurchaseOrderItemDIKeys.productNameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PurchaseOrderItemDIKeys.quantityFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PurchaseOrderItemDIKeys.unitPriceFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PurchaseOrderItemDIKeys.totalPriceFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PurchaseOrderItemDIKeys.receivedQuantityFieldCubit,
  );

  // 🛠 Managers
  // 📋 PurchaseOrderItem Form Manager
  sl.registerLazySingleton<PurchaseOrderItemFormManager>(
    () => PurchaseOrderItemFormManager(
      productNameFieldCubit: sl<TextFieldCubit>(
          instanceName: PurchaseOrderItemDIKeys.productNameFieldCubit),
      quantityFieldCubit: sl<TextFieldCubit>(
          instanceName: PurchaseOrderItemDIKeys.quantityFieldCubit),
      unitPriceFieldCubit: sl<TextFieldCubit>(
          instanceName: PurchaseOrderItemDIKeys.unitPriceFieldCubit),
      totalPriceFieldCubit: sl<TextFieldCubit>(
          instanceName: PurchaseOrderItemDIKeys.totalPriceFieldCubit),
      receivedQuantityFieldCubit: sl<TextFieldCubit>(
          instanceName: PurchaseOrderItemDIKeys.receivedQuantityFieldCubit),
    ),
  );
}
