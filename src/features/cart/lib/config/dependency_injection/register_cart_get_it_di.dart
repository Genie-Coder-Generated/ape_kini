// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_cart_get_it_di.dart';
import 'register_cart_form_fields_get_it_di.dart';

import 'register_cart_get_it_di_fire_store_data_source.dart';

import 'package:cart/cart.dart';
import 'package:cart/constants/cart_di_keys.dart';

import 'package:cart/applications/data/builders/i_builder/i_cart_data_builder.dart';
import 'package:cart/applications/data/builders/cart_data_builder.dart';

import 'package:cart/applications/managers/cart_data_manager.dart';
import 'package:cart/applications/managers/cart_form_manager.dart';

import 'package:cart/domain/usecases/save_cart.dart';
import 'package:cart/domain/usecases/update_cart.dart';
import 'package:cart/domain/usecases/delete_cart.dart';

import 'package:cart/domain/usecases/get_stream_all_carts.dart';

import 'package:cart/view_models/cart_list_cubit/cart_list_cubit.dart';
import 'package:cart/view_models/cart_selection_cubit/cart_selection_cubit.dart';
import 'package:cart/view_models/edit_cart_cubit/edit_cart_cubit.dart';
import 'package:cart/view_models/cart_delete_cubit/cart_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:cart/config/dependency_injection/register_cart_form_fields_get_it_di.dart';

void registerCartGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Cart Dependency Injection ----------------

  // 🗄 Data Sources

  registerCartGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveCart>(() => SaveCart(sl()));
  sl.registerLazySingleton<UpdateCart>(() => UpdateCart(sl()));
  sl.registerLazySingleton<DeleteCart>(() => DeleteCart(sl()));

  sl.registerLazySingleton<GetStreamAllCarts>(() => GetStreamAllCarts(sl()));

  // 🎯 Form Fields & Manager register
  registerCartFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<CartDataManager>(
    () => CartDataManager(
      saveCart: sl<SaveCart>(),
      updateCart: sl<UpdateCart>(),
      deleteCart: sl<DeleteCart>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<ICartDataBuilder>(() => CartDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeCartGetItDI();

  // 📡 View Models

  sl.registerFactory<CartListCubit>(
      () => CartListCubit(getStreamAllCarts: sl<GetStreamAllCarts>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<CartSelectionCubit>(() => CartSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<CartDeleteCubit>(
    () => CartDeleteCubit(
      cartFormManager: sl<CartFormManager>(),
      cartDataBuilder: sl<ICartDataBuilder>(),
      cartDataManager: sl<CartDataManager>(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditCartCubit>(
    () => EditCartCubit(
      cartDataBuilder: sl<ICartDataBuilder>(),
      cartFormManager: sl<CartFormManager>(),
      cartDataManager: sl<CartDataManager>(),
    ),
  );
}
