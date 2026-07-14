import 'package:shop/view_models/save_shop_list_cubit/save_shop_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeShopGetItDI() {
  /// ----------------- Shop Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveShopListCubit(
        shopDataManager: sl(),
      ));
}
