// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_wishlist_get_it_di.dart';
import 'register_wishlist_form_fields_get_it_di.dart';

import 'register_wishlist_get_it_di_fire_store_data_source.dart';

import 'package:wishlist/wishlist.dart';
import 'package:wishlist/constants/wishlist_di_keys.dart';

import 'package:wishlist/applications/data/builders/i_builder/i_wishlist_data_builder.dart';
import 'package:wishlist/applications/data/builders/wishlist_data_builder.dart';

import 'package:wishlist/applications/managers/wishlist_data_manager.dart';
import 'package:wishlist/applications/managers/wishlist_form_manager.dart';

import 'package:wishlist/domain/usecases/save_wishlist.dart';
import 'package:wishlist/domain/usecases/update_wishlist.dart';
import 'package:wishlist/domain/usecases/delete_wishlist.dart';

import 'package:wishlist/domain/usecases/get_stream_all_wishlists.dart';

import 'package:wishlist/view_models/wishlist_list_cubit/wishlist_list_cubit.dart';
import 'package:wishlist/view_models/wishlist_selection_cubit/wishlist_selection_cubit.dart';
import 'package:wishlist/view_models/edit_wishlist_cubit/edit_wishlist_cubit.dart';
import 'package:wishlist/view_models/wishlist_delete_cubit/wishlist_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:wishlist/config/dependency_injection/register_wishlist_item_snapshot_form_fields_get_it_di.dart';
import 'package:wishlist/config/dependency_injection/register_wishlist_form_fields_get_it_di.dart';

void registerWishlistGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Wishlist Dependency Injection ----------------

  // 🗄 Data Sources

  registerWishlistGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveWishlist>(() => SaveWishlist(sl()));
  sl.registerLazySingleton<UpdateWishlist>(() => UpdateWishlist(sl()));
  sl.registerLazySingleton<DeleteWishlist>(() => DeleteWishlist(sl()));

  sl.registerLazySingleton<GetStreamAllWishlists>(
      () => GetStreamAllWishlists(sl()));

  // 🎯 Form Fields & Manager register
  registerWishlistItemSnapshotFormFieldsGetItDI();
  registerWishlistFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<WishlistDataManager>(
    () => WishlistDataManager(
      saveWishlist: sl<SaveWishlist>(),
      updateWishlist: sl<UpdateWishlist>(),
      deleteWishlist: sl<DeleteWishlist>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IWishlistDataBuilder>(() => WishlistDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeWishlistGetItDI();

  // 📡 View Models

  sl.registerFactory<WishlistListCubit>(() =>
      WishlistListCubit(getStreamAllWishlists: sl<GetStreamAllWishlists>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<WishlistSelectionCubit>(
      () => WishlistSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<WishlistDeleteCubit>(
    () => WishlistDeleteCubit(
      wishlistFormManager: sl<WishlistFormManager>(),
      wishlistDataBuilder: sl<IWishlistDataBuilder>(),
      wishlistDataManager: sl<WishlistDataManager>(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditWishlistCubit>(
    () => EditWishlistCubit(
      wishlistDataBuilder: sl<IWishlistDataBuilder>(),
      wishlistFormManager: sl<WishlistFormManager>(),
      wishlistDataManager: sl<WishlistDataManager>(),
    ),
  );
}
