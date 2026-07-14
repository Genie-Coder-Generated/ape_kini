// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_shop_profile_get_it_di.dart';
import 'register_shop_profile_form_fields_get_it_di.dart';

import 'register_shop_profile_get_it_di_fire_store_data_source.dart';

import 'package:shop_profile/shop_profile.dart';
import 'package:shop_profile/constants/shop_profile_di_keys.dart';

import 'package:shop_profile/applications/data/builders/i_builder/i_shop_profile_data_builder.dart';
import 'package:shop_profile/applications/data/builders/shop_profile_data_builder.dart';

import 'package:shop_profile/applications/managers/shop_profile_data_manager.dart';
import 'package:shop_profile/applications/managers/shop_profile_form_manager.dart';

import 'package:shop_profile/domain/usecases/save_shop_profile.dart';
import 'package:shop_profile/domain/usecases/update_shop_profile.dart';
import 'package:shop_profile/domain/usecases/delete_shop_profile.dart';

import 'package:shop_profile/domain/usecases/get_stream_all_shop_profiles.dart';

import 'package:shop_profile/view_models/shop_profile_list_cubit/shop_profile_list_cubit.dart';
import 'package:shop_profile/view_models/shop_profile_selection_cubit/shop_profile_selection_cubit.dart';
import 'package:shop_profile/view_models/edit_shop_profile_cubit/edit_shop_profile_cubit.dart';
import 'package:shop_profile/view_models/shop_profile_delete_cubit/shop_profile_delete_cubit.dart';

import 'package:shop_profile/domain/usecases/upload_shop_profile_image.dart';
import 'package:shop_profile/domain/usecases/delete_shop_profile_image.dart';
import 'package:shop_profile/applications/managers/shop_profile_image_manager.dart';
import 'package:shop_profile/applications/managers/shop_profile_image_state_manager.dart';
import 'package:shop_profile/domain/repositories/i_repositories/i_shop_profile_image_repository.dart';

import 'package:shop_profile/data/data_sources/fire_storage_data_sources/i_data_sources/i_shop_profile_image_service.dart';
import 'package:shop_profile/data/data_sources/fire_storage_data_sources/shop_profile_image_service_fire_storage_data_source_impl.dart';
import 'package:shop_profile/domain/repositories/shop_profile_image_repository_fire_storage_data_source_impl.dart';

// Form Fields & Manager imports
import 'package:shop_profile/config/dependency_injection/register_shop_profile_form_fields_get_it_di.dart';

void registerShopProfileGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- ShopProfile Dependency Injection ----------------

  // 🗄 Data Sources

  registerShopProfileGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveShopProfile>(() => SaveShopProfile(sl()));
  sl.registerLazySingleton<UpdateShopProfile>(() => UpdateShopProfile(sl()));
  sl.registerLazySingleton<DeleteShopProfile>(() => DeleteShopProfile(sl()));

  sl.registerLazySingleton<GetStreamAllShopProfiles>(
      () => GetStreamAllShopProfiles(sl()));

  // 🖼 Image Use Cases
  sl.registerLazySingleton<UploadShopProfileImage>(
      () => UploadShopProfileImage(sl()));
  sl.registerLazySingleton<DeleteShopProfileImage>(
      () => DeleteShopProfileImage(sl()));

  // 🎯 Form Fields & Manager register
  registerShopProfileFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<ShopProfileDataManager>(
    () => ShopProfileDataManager(
      saveShopProfile: sl<SaveShopProfile>(),
      updateShopProfile: sl<UpdateShopProfile>(),
      deleteShopProfile: sl<DeleteShopProfile>(),
    ),
  );

  // 🖼 Image Manager
  sl.registerLazySingleton<ShopProfileImageManager>(
    () => ShopProfileImageManager(
      uploadShopProfileImage: sl<UploadShopProfileImage>(),
      deleteShopProfileImage: sl<DeleteShopProfileImage>(),
    ),
  );

  sl.registerFactory<ShopProfileImageStateManager>(
    () => ShopProfileImageStateManager(
      shopProfileDataBuilder: sl<IShopProfileDataBuilder>(),
      shopProfileImageManager: sl<ShopProfileImageManager>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IShopProfileDataBuilder>(
      () => ShopProfileDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeShopProfileGetItDI();

  // 📡 View Models

  sl.registerFactory<ShopProfileListCubit>(() => ShopProfileListCubit(
      getStreamAllShopProfiles: sl<GetStreamAllShopProfiles>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<ShopProfileSelectionCubit>(
      () => ShopProfileSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<ShopProfileDeleteCubit>(
    () => ShopProfileDeleteCubit(
      shopProfileFormManager: sl<ShopProfileFormManager>(),
      shopProfileDataBuilder: sl<IShopProfileDataBuilder>(),
      shopProfileDataManager: sl<ShopProfileDataManager>(),
      shopProfileImageStateManager: sl<ShopProfileImageStateManager>(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditShopProfileCubit>(
    () => EditShopProfileCubit(
      shopProfileDataBuilder: sl<IShopProfileDataBuilder>(),
      shopProfileFormManager: sl<ShopProfileFormManager>(),
      shopProfileDataManager: sl<ShopProfileDataManager>(),
      shopProfileImageStateManager: sl<ShopProfileImageStateManager>(),
    ),
  );
}
