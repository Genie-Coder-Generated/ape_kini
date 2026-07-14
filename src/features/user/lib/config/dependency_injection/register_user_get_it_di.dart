// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_user_get_it_di.dart';
import 'register_user_form_fields_get_it_di.dart';

import 'register_user_get_it_di_fire_store_data_source.dart';

import 'package:user/user.dart';
import 'package:user/constants/user_di_keys.dart';

import 'package:user/applications/data/builders/i_builder/i_user_data_builder.dart';
import 'package:user/applications/data/builders/user_data_builder.dart';

import 'package:user/applications/managers/user_data_manager.dart';
import 'package:user/applications/managers/user_form_manager.dart';

import 'package:user/domain/usecases/save_user.dart';
import 'package:user/domain/usecases/update_user.dart';
import 'package:user/domain/usecases/delete_user.dart';

import 'package:user/domain/usecases/get_all_users.dart';

import 'package:user/view_models/user_list_cubit/user_list_cubit.dart';
import 'package:user/view_models/user_selection_cubit/user_selection_cubit.dart';
import 'package:user/view_models/edit_user_cubit/edit_user_cubit.dart';
import 'package:user/view_models/user_delete_cubit/user_delete_cubit.dart';

import 'package:location_reader/location_reader.dart';

import 'package:user/domain/usecases/upload_user_image.dart';
import 'package:user/domain/usecases/delete_user_image.dart';
import 'package:user/applications/managers/user_image_manager.dart';
import 'package:user/applications/managers/user_image_state_manager.dart';
import 'package:user/domain/repositories/i_repositories/i_user_image_repository.dart';

import 'package:user/data/data_sources/fire_storage_data_sources/i_data_sources/i_user_image_service.dart';
import 'package:user/data/data_sources/fire_storage_data_sources/user_image_service_fire_storage_data_source_impl.dart';
import 'package:user/domain/repositories/user_image_repository_fire_storage_data_source_impl.dart';

// Form Fields & Manager imports
import 'package:user/config/dependency_injection/register_user_form_fields_get_it_di.dart';

void registerUserGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- User Dependency Injection ----------------

  // 🗄 Data Sources

  registerUserGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveUser>(() => SaveUser(sl()));
  sl.registerLazySingleton<UpdateUser>(() => UpdateUser(sl()));
  sl.registerLazySingleton<DeleteUser>(() => DeleteUser(sl()));

  sl.registerLazySingleton<GetAllUsers>(() => GetAllUsers(sl()));

  // 🖼 Image Use Cases
  sl.registerLazySingleton<UploadUserImage>(() => UploadUserImage(sl()));
  sl.registerLazySingleton<DeleteUserImage>(() => DeleteUserImage(sl()));

  // 🎯 Form Fields & Manager register
  registerUserFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<UserDataManager>(
    () => UserDataManager(
      saveUser: sl<SaveUser>(),
      updateUser: sl<UpdateUser>(),
      deleteUser: sl<DeleteUser>(),
    ),
  );

  // 🖼 Image Manager
  sl.registerLazySingleton<UserImageManager>(
    () => UserImageManager(
      uploadUserImage: sl<UploadUserImage>(),
      deleteUserImage: sl<DeleteUserImage>(),
    ),
  );

  sl.registerFactory<UserImageStateManager>(
    () => UserImageStateManager(
      userDataBuilder: sl<IUserDataBuilder>(),
      userImageManager: sl<UserImageManager>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IUserDataBuilder>(() => UserDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeUserGetItDI();

  // 📡 View Models

  sl.registerFactory<UserListCubit>(
      () => UserListCubit(getAllUsers: sl<GetAllUsers>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<UserSelectionCubit>(() => UserSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<UserDeleteCubit>(
    () => UserDeleteCubit(
      userFormManager: sl<UserFormManager>(),
      userDataBuilder: sl<IUserDataBuilder>(),
      userDataManager: sl<UserDataManager>(),
      userImageStateManager: sl<UserImageStateManager>(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditUserCubit>(
    () => EditUserCubit(
      userDataBuilder: sl<IUserDataBuilder>(),
      userFormManager: sl<UserFormManager>(),
      userDataManager: sl<UserDataManager>(),
      userImageStateManager: sl<UserImageStateManager>(),
    ),
  );
}
