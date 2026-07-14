import 'package:shop_profile/view_models/save_shop_profile_list_cubit/save_shop_profile_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeShopProfileGetItDI() {
  /// ----------------- ShopProfile Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveShopProfileListCubit(
        shopProfileDataManager: sl(),
      ));
}
