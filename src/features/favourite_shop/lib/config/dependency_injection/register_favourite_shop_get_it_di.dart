// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_favourite_shop_get_it_di.dart';
import 'register_favourite_shop_form_fields_get_it_di.dart';

import 'register_favourite_shop_get_it_di_fire_store_data_source.dart';

import 'package:favourite_shop/favourite_shop.dart';
import 'package:favourite_shop/constants/favourite_shop_di_keys.dart';

import 'package:favourite_shop/applications/data/builders/i_builder/i_favourite_shop_data_builder.dart';
import 'package:favourite_shop/applications/data/builders/favourite_shop_data_builder.dart';

import 'package:favourite_shop/applications/managers/favourite_shop_data_manager.dart';
import 'package:favourite_shop/applications/managers/favourite_shop_form_manager.dart';

import 'package:favourite_shop/domain/usecases/save_favourite_shop.dart';
import 'package:favourite_shop/domain/usecases/update_favourite_shop.dart';
import 'package:favourite_shop/domain/usecases/delete_favourite_shop.dart';

import 'package:favourite_shop/domain/usecases/get_stream_all_favourite_shops.dart';

import 'package:favourite_shop/view_models/favourite_shop_list_cubit/favourite_shop_list_cubit.dart';
import 'package:favourite_shop/view_models/favourite_shop_selection_cubit/favourite_shop_selection_cubit.dart';
import 'package:favourite_shop/view_models/edit_favourite_shop_cubit/edit_favourite_shop_cubit.dart';
import 'package:favourite_shop/view_models/favourite_shop_delete_cubit/favourite_shop_delete_cubit.dart';

import 'package:favourite_shop/view_models/favourite_shop_search_cubit/favourite_shop_search_cubit.dart';

import 'package:favourite_shop/domain/usecases/upload_favourite_shop_image.dart';
import 'package:favourite_shop/domain/usecases/delete_favourite_shop_image.dart';
import 'package:favourite_shop/applications/managers/favourite_shop_image_manager.dart';
import 'package:favourite_shop/applications/managers/favourite_shop_image_state_manager.dart';
import 'package:favourite_shop/domain/repositories/i_repositories/i_favourite_shop_image_repository.dart';

import 'package:favourite_shop/data/data_sources/fire_storage_data_sources/i_data_sources/i_favourite_shop_image_service.dart';
import 'package:favourite_shop/data/data_sources/fire_storage_data_sources/favourite_shop_image_service_fire_storage_data_source_impl.dart';
import 'package:favourite_shop/domain/repositories/favourite_shop_image_repository_fire_storage_data_source_impl.dart';

// Form Fields & Manager imports
import 'package:favourite_shop/config/dependency_injection/register_favourite_shop_form_fields_get_it_di.dart';

void registerFavouriteShopGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- FavouriteShop Dependency Injection ----------------

  // 🗄 Data Sources

  registerFavouriteShopGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveFavouriteShop>(() => SaveFavouriteShop(sl()));
  sl.registerLazySingleton<UpdateFavouriteShop>(
      () => UpdateFavouriteShop(sl()));
  sl.registerLazySingleton<DeleteFavouriteShop>(
      () => DeleteFavouriteShop(sl()));

  sl.registerLazySingleton<GetStreamAllFavouriteShops>(
      () => GetStreamAllFavouriteShops(sl()));

  // 🖼 Image Use Cases
  sl.registerLazySingleton<UploadFavouriteShopImage>(
      () => UploadFavouriteShopImage(sl()));
  sl.registerLazySingleton<DeleteFavouriteShopImage>(
      () => DeleteFavouriteShopImage(sl()));

  // 🎯 Form Fields & Manager register
  registerFavouriteShopFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<FavouriteShopDataManager>(
    () => FavouriteShopDataManager(
      saveFavouriteShop: sl<SaveFavouriteShop>(),
      updateFavouriteShop: sl<UpdateFavouriteShop>(),
      deleteFavouriteShop: sl<DeleteFavouriteShop>(),
    ),
  );

  // 🖼 Image Manager
  sl.registerLazySingleton<FavouriteShopImageManager>(
    () => FavouriteShopImageManager(
      uploadFavouriteShopImage: sl<UploadFavouriteShopImage>(),
      deleteFavouriteShopImage: sl<DeleteFavouriteShopImage>(),
    ),
  );

  sl.registerFactory<FavouriteShopImageStateManager>(
    () => FavouriteShopImageStateManager(
      favouriteShopDataBuilder: sl<IFavouriteShopDataBuilder>(),
      favouriteShopImageManager: sl<FavouriteShopImageManager>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IFavouriteShopDataBuilder>(
      () => FavouriteShopDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeFavouriteShopGetItDI();

  // 📡 View Models

  sl.registerLazySingleton<FavouriteShopListCubit>(() => FavouriteShopListCubit(
      getStreamAllFavouriteShops: sl<GetStreamAllFavouriteShops>()));
  sl.registerFactory<FavouriteShopSearchCubit>(() => FavouriteShopSearchCubit(
      favouriteShopListCubit: sl<FavouriteShopListCubit>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<FavouriteShopSelectionCubit>(
      () => FavouriteShopSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<FavouriteShopDeleteCubit>(
    () => FavouriteShopDeleteCubit(
      favouriteShopFormManager: sl<FavouriteShopFormManager>(),
      favouriteShopDataBuilder: sl<IFavouriteShopDataBuilder>(),
      favouriteShopDataManager: sl<FavouriteShopDataManager>(),
      favouriteShopImageStateManager: sl<FavouriteShopImageStateManager>(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditFavouriteShopCubit>(
    () => EditFavouriteShopCubit(
      favouriteShopDataBuilder: sl<IFavouriteShopDataBuilder>(),
      favouriteShopFormManager: sl<FavouriteShopFormManager>(),
      favouriteShopDataManager: sl<FavouriteShopDataManager>(),
      favouriteShopImageStateManager: sl<FavouriteShopImageStateManager>(),
      shopCategorySelectionCubit: sl(),
    ),
  );
}
