import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:revenue/constants/revenue_di_keys.dart';
import 'package:revenue/applications/managers/revenue_form_manager.dart';

void registerRevenueFormFieldsGetItDI() {
  // 🎯 Revenue Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RevenueDIKeys.totalOrdersFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RevenueDIKeys.totalSalesCountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RevenueDIKeys.totalRefundsFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RevenueDIKeys.grossRevenueFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RevenueDIKeys.totalDiscountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RevenueDIKeys.vatCollectedFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RevenueDIKeys.totalPaidFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RevenueDIKeys.netRevenueFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RevenueDIKeys.totalCostFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RevenueDIKeys.grossProfitFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RevenueDIKeys.refundAmountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RevenueDIKeys.refundDiscountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RevenueDIKeys.refundVatFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RevenueDIKeys.refundProfitLossFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RevenueDIKeys.finalRevenueFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RevenueDIKeys.finalDiscountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RevenueDIKeys.finalVatFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RevenueDIKeys.finalCostFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RevenueDIKeys.netProfitFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: RevenueDIKeys.dateFieldCubit,
  );

  // 🛠 Managers
  // 📋 Revenue Form Manager
  sl.registerLazySingleton<RevenueFormManager>(
    () => RevenueFormManager(
      totalOrdersFieldCubit:
          sl<TextFieldCubit>(instanceName: RevenueDIKeys.totalOrdersFieldCubit),
      totalSalesCountFieldCubit: sl<TextFieldCubit>(
          instanceName: RevenueDIKeys.totalSalesCountFieldCubit),
      totalRefundsFieldCubit: sl<TextFieldCubit>(
          instanceName: RevenueDIKeys.totalRefundsFieldCubit),
      grossRevenueFieldCubit: sl<TextFieldCubit>(
          instanceName: RevenueDIKeys.grossRevenueFieldCubit),
      totalDiscountFieldCubit: sl<TextFieldCubit>(
          instanceName: RevenueDIKeys.totalDiscountFieldCubit),
      vatCollectedFieldCubit: sl<TextFieldCubit>(
          instanceName: RevenueDIKeys.vatCollectedFieldCubit),
      totalPaidFieldCubit:
          sl<TextFieldCubit>(instanceName: RevenueDIKeys.totalPaidFieldCubit),
      netRevenueFieldCubit:
          sl<TextFieldCubit>(instanceName: RevenueDIKeys.netRevenueFieldCubit),
      totalCostFieldCubit:
          sl<TextFieldCubit>(instanceName: RevenueDIKeys.totalCostFieldCubit),
      grossProfitFieldCubit:
          sl<TextFieldCubit>(instanceName: RevenueDIKeys.grossProfitFieldCubit),
      refundAmountFieldCubit: sl<TextFieldCubit>(
          instanceName: RevenueDIKeys.refundAmountFieldCubit),
      refundDiscountFieldCubit: sl<TextFieldCubit>(
          instanceName: RevenueDIKeys.refundDiscountFieldCubit),
      refundVatFieldCubit:
          sl<TextFieldCubit>(instanceName: RevenueDIKeys.refundVatFieldCubit),
      refundProfitLossFieldCubit: sl<TextFieldCubit>(
          instanceName: RevenueDIKeys.refundProfitLossFieldCubit),
      finalRevenueFieldCubit: sl<TextFieldCubit>(
          instanceName: RevenueDIKeys.finalRevenueFieldCubit),
      finalDiscountFieldCubit: sl<TextFieldCubit>(
          instanceName: RevenueDIKeys.finalDiscountFieldCubit),
      finalVatFieldCubit:
          sl<TextFieldCubit>(instanceName: RevenueDIKeys.finalVatFieldCubit),
      finalCostFieldCubit:
          sl<TextFieldCubit>(instanceName: RevenueDIKeys.finalCostFieldCubit),
      netProfitFieldCubit:
          sl<TextFieldCubit>(instanceName: RevenueDIKeys.netProfitFieldCubit),
      dateFieldCubit:
          sl<DateTimeCubit>(instanceName: RevenueDIKeys.dateFieldCubit),
    ),
  );
}
