import 'package:shop_category/view_models/save_shop_category_list_cubit/save_shop_category_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeShopCategoryGetItDI() {
  /// ----------------- ShopCategory Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveShopCategoryListCubit(
        shopCategoryDataManager: sl(),
      ));
}
