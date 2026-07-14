import 'package:product_category/view_models/save_product_category_list_cubit/save_product_category_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeProductCategoryGetItDI() {
  /// ----------------- ProductCategory Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveProductCategoryListCubit(
        shopCategorySelectionCubit: sl(),
        productCategoryDataManager: sl(),
      ));
}
