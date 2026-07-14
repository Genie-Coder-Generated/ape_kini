import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:shop/constants/shop_metrics_di_keys.dart';
import 'package:shop/applications/managers/shop_metrics_form_manager.dart';

void registerShopMetricsFormFieldsGetItDI() {
  // 🎯 ShopMetrics Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ShopMetricsDIKeys.totalOrdersFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ShopMetricsDIKeys.completedOrdersFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ShopMetricsDIKeys.cancelledOrdersFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ShopMetricsDIKeys.totalRevenueFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ShopMetricsDIKeys.totalDueFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ShopMetricsDIKeys.totalProductsFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ShopMetricsDIKeys.totalStaffsFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ShopMetricsDIKeys.storageUsedMBFieldCubit,
  );

  // 🛠 Managers
  // 📋 ShopMetrics Form Manager
  sl.registerLazySingleton<ShopMetricsFormManager>(
    () => ShopMetricsFormManager(
      totalOrdersFieldCubit: sl<TextFieldCubit>(
          instanceName: ShopMetricsDIKeys.totalOrdersFieldCubit),
      completedOrdersFieldCubit: sl<TextFieldCubit>(
          instanceName: ShopMetricsDIKeys.completedOrdersFieldCubit),
      cancelledOrdersFieldCubit: sl<TextFieldCubit>(
          instanceName: ShopMetricsDIKeys.cancelledOrdersFieldCubit),
      totalRevenueFieldCubit: sl<TextFieldCubit>(
          instanceName: ShopMetricsDIKeys.totalRevenueFieldCubit),
      totalDueFieldCubit: sl<TextFieldCubit>(
          instanceName: ShopMetricsDIKeys.totalDueFieldCubit),
      totalProductsFieldCubit: sl<TextFieldCubit>(
          instanceName: ShopMetricsDIKeys.totalProductsFieldCubit),
      totalStaffsFieldCubit: sl<TextFieldCubit>(
          instanceName: ShopMetricsDIKeys.totalStaffsFieldCubit),
      storageUsedMBFieldCubit: sl<TextFieldCubit>(
          instanceName: ShopMetricsDIKeys.storageUsedMBFieldCubit),
    ),
  );
}
