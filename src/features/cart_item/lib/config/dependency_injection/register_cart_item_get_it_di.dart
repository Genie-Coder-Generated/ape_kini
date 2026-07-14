// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_cart_item_get_it_di.dart';
import 'register_cart_item_form_fields_get_it_di.dart';

import 'register_cart_item_get_it_di_fire_store_data_source.dart';

import 'package:cart_item/cart_item.dart';
import 'package:cart_item/constants/cart_item_di_keys.dart';

import 'package:cart_item/applications/data/builders/i_builder/i_cart_item_data_builder.dart';
import 'package:cart_item/applications/data/builders/cart_item_data_builder.dart';

import 'package:cart_item/applications/managers/cart_item_data_manager.dart';
import 'package:cart_item/applications/managers/cart_item_form_manager.dart';

import 'package:cart_item/domain/usecases/save_cart_item.dart';
import 'package:cart_item/domain/usecases/update_cart_item.dart';
import 'package:cart_item/domain/usecases/delete_cart_item.dart';

import 'package:cart_item/domain/usecases/get_stream_all_cart_items.dart';

import 'package:cart_item/view_models/cart_item_list_cubit/cart_item_list_cubit.dart';
import 'package:cart_item/view_models/cart_item_selection_cubit/cart_item_selection_cubit.dart';
import 'package:cart_item/view_models/edit_cart_item_cubit/edit_cart_item_cubit.dart';
import 'package:cart_item/view_models/cart_item_delete_cubit/cart_item_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:cart_item/config/dependency_injection/register_cart_item_form_fields_get_it_di.dart';

void registerCartItemGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- CartItem Dependency Injection ----------------

  // 🗄 Data Sources

  registerCartItemGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveCartItem>(() => SaveCartItem(sl()));
  sl.registerLazySingleton<UpdateCartItem>(() => UpdateCartItem(sl()));
  sl.registerLazySingleton<DeleteCartItem>(() => DeleteCartItem(sl()));

  sl.registerLazySingleton<GetStreamAllCartItems>(
      () => GetStreamAllCartItems(sl()));

  // 🎯 Form Fields & Manager register
  registerCartItemFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<CartItemDataManager>(
    () => CartItemDataManager(
      saveCartItem: sl<SaveCartItem>(),
      updateCartItem: sl<UpdateCartItem>(),
      deleteCartItem: sl<DeleteCartItem>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<ICartItemDataBuilder>(() => CartItemDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeCartItemGetItDI();

  // 📡 View Models

  sl.registerFactory<CartItemListCubit>(() => CartItemListCubit(
      shopSelectionCubit: sl(),
      getStreamAllCartItems: sl<GetStreamAllCartItems>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<CartItemSelectionCubit>(
      () => CartItemSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<CartItemDeleteCubit>(
    () => CartItemDeleteCubit(
      cartItemFormManager: sl<CartItemFormManager>(),
      cartItemDataBuilder: sl<ICartItemDataBuilder>(),
      cartItemDataManager: sl<CartItemDataManager>(),
      shopSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditCartItemCubit>(
    () => EditCartItemCubit(
      cartItemDataBuilder: sl<ICartItemDataBuilder>(),
      cartItemFormManager: sl<CartItemFormManager>(),
      cartItemDataManager: sl<CartItemDataManager>(),
      shopSelectionCubit: sl(),
    ),
  );
}
