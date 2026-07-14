// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_shop_get_it_di.dart';
import 'register_shop_form_fields_get_it_di.dart';

import 'register_shop_get_it_di_fire_store_data_source.dart';

import 'package:shop/shop.dart';
import 'package:shop/constants/shop_di_keys.dart';

import 'package:shop/applications/data/builders/i_builder/i_shop_data_builder.dart';
import 'package:shop/applications/data/builders/shop_data_builder.dart';

import 'package:shop/applications/managers/shop_data_manager.dart';
import 'package:shop/applications/managers/shop_form_manager.dart';

import 'package:shop/domain/usecases/save_shop.dart';
import 'package:shop/domain/usecases/update_shop.dart';
import 'package:shop/domain/usecases/delete_shop.dart';

import 'package:shop/domain/usecases/get_all_shops.dart';

import 'package:shop/view_models/shop_list_cubit/shop_list_cubit.dart';
import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';
import 'package:shop/view_models/edit_shop_cubit/edit_shop_cubit.dart';
import 'package:shop/view_models/shop_delete_cubit/shop_delete_cubit.dart';

import 'package:shop/view_models/shop_search_cubit/shop_search_cubit.dart';

// Form Fields & Manager imports
import 'package:shop/config/dependency_injection/register_shop_metrics_form_fields_get_it_di.dart';
import 'package:shop/config/dependency_injection/register_system_status_form_fields_get_it_di.dart';
import 'package:shop/config/dependency_injection/register_business_settings_form_fields_get_it_di.dart';
import 'package:shop/config/dependency_injection/register_public_shop_form_fields_get_it_di.dart';
import 'package:shop/config/dependency_injection/register_sell_capabilities_form_fields_get_it_di.dart';
import 'package:shop/config/dependency_injection/register_contact_visibility_form_fields_get_it_di.dart';
import 'package:shop/config/dependency_injection/register_public_address_form_fields_get_it_di.dart';
import 'package:shop/config/dependency_injection/register_contact_form_fields_get_it_di.dart';
import 'package:shop/config/dependency_injection/register_shop_form_fields_get_it_di.dart';

void registerShopGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Shop Dependency Injection ----------------

  // 🗄 Data Sources

  registerShopGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveShop>(() => SaveShop(sl()));
  sl.registerLazySingleton<UpdateShop>(() => UpdateShop(sl()));
  sl.registerLazySingleton<DeleteShop>(() => DeleteShop(sl()));

  sl.registerLazySingleton<GetAllShops>(() => GetAllShops(sl()));

  // 🎯 Form Fields & Manager register
  registerShopMetricsFormFieldsGetItDI();
  registerSystemStatusFormFieldsGetItDI();
  registerBusinessSettingsFormFieldsGetItDI();
  registerPublicShopFormFieldsGetItDI();
  registerSellCapabilitiesFormFieldsGetItDI();
  registerContactVisibilityFormFieldsGetItDI();
  registerPublicAddressFormFieldsGetItDI();
  registerContactFormFieldsGetItDI();
  registerShopFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<ShopDataManager>(
    () => ShopDataManager(
      saveShop: sl<SaveShop>(),
      updateShop: sl<UpdateShop>(),
      deleteShop: sl<DeleteShop>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IShopDataBuilder>(() => ShopDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeShopGetItDI();

  // 📡 View Models

  sl.registerLazySingleton<ShopListCubit>(
      () => ShopListCubit(getAllShops: sl<GetAllShops>()));
  sl.registerFactory<ShopSearchCubit>(
      () => ShopSearchCubit(shopListCubit: sl<ShopListCubit>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<ShopSelectionCubit>(() => ShopSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<ShopDeleteCubit>(
    () => ShopDeleteCubit(
      shopFormManager: sl<ShopFormManager>(),
      shopDataBuilder: sl<IShopDataBuilder>(),
      shopDataManager: sl<ShopDataManager>(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditShopCubit>(
    () => EditShopCubit(
      shopDataBuilder: sl<IShopDataBuilder>(),
      shopFormManager: sl<ShopFormManager>(),
      shopDataManager: sl<ShopDataManager>(),
    ),
  );
}
