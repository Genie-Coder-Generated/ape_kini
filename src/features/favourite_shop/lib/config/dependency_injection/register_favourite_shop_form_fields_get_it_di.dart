import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:favourite_shop/constants/favourite_shop_di_keys.dart';
import 'package:favourite_shop/applications/managers/favourite_shop_form_manager.dart';

void registerFavouriteShopFormFieldsGetItDI() {
  // 🎯 FavouriteShop Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PositiveNumberValidator>(),
    ),
    instanceName: FavouriteShopDIKeys.totalDueFieldCubit,
  );

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: FavouriteShopDIKeys.imgUrlFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: FavouriteShopDIKeys.shopNameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: FavouriteShopDIKeys.ratingFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: FavouriteShopDIKeys.isOpenSwitchCubit,
  );

  // 🛠 Managers
  // 📋 FavouriteShop Form Manager
  sl.registerLazySingleton<FavouriteShopFormManager>(
    () => FavouriteShopFormManager(
      totalDueFieldCubit: sl<TextFieldCubit>(
          instanceName: FavouriteShopDIKeys.totalDueFieldCubit),
      imgUrlFieldCubit: sl<ImageFieldCubit>(
          instanceName: FavouriteShopDIKeys.imgUrlFieldCubit),
      shopNameFieldCubit: sl<TextFieldCubit>(
          instanceName: FavouriteShopDIKeys.shopNameFieldCubit),
      ratingFieldCubit: sl<TextFieldCubit>(
          instanceName: FavouriteShopDIKeys.ratingFieldCubit),
      isOpenSwitchCubit:
          sl<SwitchCubit>(instanceName: FavouriteShopDIKeys.isOpenSwitchCubit),
    ),
  );
}
