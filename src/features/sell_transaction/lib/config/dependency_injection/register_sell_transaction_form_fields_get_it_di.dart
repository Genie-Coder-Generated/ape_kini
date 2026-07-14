import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:sell_transaction/constants/sell_transaction_di_keys.dart';
import 'package:sell_transaction/applications/managers/sell_transaction_form_manager.dart';

import 'package:product/applications/managers/selling_unit_form_manager.dart';

void registerSellTransactionFormFieldsGetItDI() {
  // 🎯 SellTransaction Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PositiveNumberValidator>(),
    ),
    instanceName: SellTransactionDIKeys.quantityInSellingUnitFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PositiveNumberValidator>(),
    ),
    instanceName: SellTransactionDIKeys.quantitySoldInBaseUnitFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SellTransactionDIKeys.totalDiscountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SellTransactionDIKeys.offerFreeQuantityFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SellTransactionDIKeys.vatAmountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SellTransactionDIKeys.grossRevenueFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SellTransactionDIKeys.totalPaidFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SellTransactionDIKeys.totalCostFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SellTransactionDIKeys.profitFieldCubit,
  );

  // 🛠 Managers
  // 📋 SellTransaction Form Manager
  sl.registerLazySingleton<SellTransactionFormManager>(
    () => SellTransactionFormManager(
      quantityInSellingUnitFieldCubit: sl<TextFieldCubit>(
          instanceName: SellTransactionDIKeys.quantityInSellingUnitFieldCubit),
      quantitySoldInBaseUnitFieldCubit: sl<TextFieldCubit>(
          instanceName: SellTransactionDIKeys.quantitySoldInBaseUnitFieldCubit),
      totalDiscountFieldCubit: sl<TextFieldCubit>(
          instanceName: SellTransactionDIKeys.totalDiscountFieldCubit),
      offerFreeQuantityFieldCubit: sl<TextFieldCubit>(
          instanceName: SellTransactionDIKeys.offerFreeQuantityFieldCubit),
      vatAmountFieldCubit: sl<TextFieldCubit>(
          instanceName: SellTransactionDIKeys.vatAmountFieldCubit),
      grossRevenueFieldCubit: sl<TextFieldCubit>(
          instanceName: SellTransactionDIKeys.grossRevenueFieldCubit),
      totalPaidFieldCubit: sl<TextFieldCubit>(
          instanceName: SellTransactionDIKeys.totalPaidFieldCubit),
      totalCostFieldCubit: sl<TextFieldCubit>(
          instanceName: SellTransactionDIKeys.totalCostFieldCubit),
      profitFieldCubit: sl<TextFieldCubit>(
          instanceName: SellTransactionDIKeys.profitFieldCubit),
      sellingUnitFormManager: sl<SellingUnitFormManager>(),
    ),
  );
}
