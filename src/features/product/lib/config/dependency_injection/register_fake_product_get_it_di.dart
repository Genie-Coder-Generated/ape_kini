import 'package:product/view_models/save_product_list_cubit/save_product_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeProductGetItDI() {
  /// ----------------- Product Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveProductListCubit(
        shopSelectionCubit: sl(),
        productDataManager: sl(),
      ));
}
