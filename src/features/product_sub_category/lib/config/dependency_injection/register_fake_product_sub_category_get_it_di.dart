import 'package:product_sub_category/view_models/save_product_sub_category_list_cubit/save_product_sub_category_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeProductSubCategoryGetItDI() {
  /// ----------------- ProductSubCategory Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveProductSubCategoryListCubit(
        shopCategorySelectionCubit: sl(),
        productCategorySelectionCubit: sl(),
        productSubCategoryDataManager: sl(),
      ));
}
