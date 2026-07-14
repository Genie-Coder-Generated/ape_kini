import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:product_revenue/constants/product_revenue_di_keys.dart';
import 'package:product_revenue/applications/managers/product_revenue_form_manager.dart';

void registerProductRevenueFormFieldsGetItDI() {
  // 🎯 ProductRevenue Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductRevenueDIKeys.quantitySoldInBaseUnitFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductRevenueDIKeys.totalTransactionsFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductRevenueDIKeys.totalRefundsFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductRevenueDIKeys.totalRevenueFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductRevenueDIKeys.totalDiscountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductRevenueDIKeys.totalPaidFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductRevenueDIKeys.totalCostFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductRevenueDIKeys.totalProfitFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductRevenueDIKeys.totalVatFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductRevenueDIKeys.refundAmountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductRevenueDIKeys.refundDiscountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductRevenueDIKeys.refundVatFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductRevenueDIKeys.refundProfitLossFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductRevenueDIKeys.finalRevenueFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductRevenueDIKeys.finalDiscountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductRevenueDIKeys.finalVatFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductRevenueDIKeys.finalCostFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductRevenueDIKeys.finalProfitFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: ProductRevenueDIKeys.dateFieldCubit,
  );

  // 🛠 Managers
  // 📋 ProductRevenue Form Manager
  sl.registerLazySingleton<ProductRevenueFormManager>(
    () => ProductRevenueFormManager(
      quantitySoldInBaseUnitFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductRevenueDIKeys.quantitySoldInBaseUnitFieldCubit),
      totalTransactionsFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductRevenueDIKeys.totalTransactionsFieldCubit),
      totalRefundsFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductRevenueDIKeys.totalRefundsFieldCubit),
      totalRevenueFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductRevenueDIKeys.totalRevenueFieldCubit),
      totalDiscountFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductRevenueDIKeys.totalDiscountFieldCubit),
      totalPaidFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductRevenueDIKeys.totalPaidFieldCubit),
      totalCostFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductRevenueDIKeys.totalCostFieldCubit),
      totalProfitFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductRevenueDIKeys.totalProfitFieldCubit),
      totalVatFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductRevenueDIKeys.totalVatFieldCubit),
      refundAmountFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductRevenueDIKeys.refundAmountFieldCubit),
      refundDiscountFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductRevenueDIKeys.refundDiscountFieldCubit),
      refundVatFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductRevenueDIKeys.refundVatFieldCubit),
      refundProfitLossFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductRevenueDIKeys.refundProfitLossFieldCubit),
      finalRevenueFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductRevenueDIKeys.finalRevenueFieldCubit),
      finalDiscountFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductRevenueDIKeys.finalDiscountFieldCubit),
      finalVatFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductRevenueDIKeys.finalVatFieldCubit),
      finalCostFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductRevenueDIKeys.finalCostFieldCubit),
      finalProfitFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductRevenueDIKeys.finalProfitFieldCubit),
      dateFieldCubit:
          sl<DateTimeCubit>(instanceName: ProductRevenueDIKeys.dateFieldCubit),
    ),
  );
}
