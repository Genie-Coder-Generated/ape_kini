import 'package:favourite_shop/view_models/save_favourite_shop_list_cubit/save_favourite_shop_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeFavouriteShopGetItDI() {
  /// ----------------- FavouriteShop Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveFavouriteShopListCubit(
        favouriteShopDataManager: sl(),
      ));
}
