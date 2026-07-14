// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_notification_get_it_di.dart';
import 'register_notification_form_fields_get_it_di.dart';

import 'register_notification_get_it_di_fire_store_data_source.dart';

import 'package:notification/notification.dart';
import 'package:notification/constants/notification_di_keys.dart';

import 'package:notification/applications/data/builders/i_builder/i_notification_data_builder.dart';
import 'package:notification/applications/data/builders/notification_data_builder.dart';

import 'package:notification/applications/managers/notification_data_manager.dart';
import 'package:notification/applications/managers/notification_form_manager.dart';

import 'package:notification/domain/usecases/save_notification.dart';
import 'package:notification/domain/usecases/update_notification.dart';
import 'package:notification/domain/usecases/delete_notification.dart';

import 'package:notification/domain/usecases/get_stream_all_notifications.dart';

import 'package:notification/view_models/notification_list_cubit/notification_list_cubit.dart';
import 'package:notification/view_models/notification_selection_cubit/notification_selection_cubit.dart';
import 'package:notification/view_models/edit_notification_cubit/edit_notification_cubit.dart';
import 'package:notification/view_models/notification_delete_cubit/notification_delete_cubit.dart';

import 'package:notification/domain/usecases/upload_notification_image.dart';
import 'package:notification/domain/usecases/delete_notification_image.dart';
import 'package:notification/applications/managers/notification_image_manager.dart';
import 'package:notification/applications/managers/notification_image_state_manager.dart';
import 'package:notification/domain/repositories/i_repositories/i_notification_image_repository.dart';

import 'package:notification/data/data_sources/fire_storage_data_sources/i_data_sources/i_notification_image_service.dart';
import 'package:notification/data/data_sources/fire_storage_data_sources/notification_image_service_fire_storage_data_source_impl.dart';
import 'package:notification/domain/repositories/notification_image_repository_fire_storage_data_source_impl.dart';

// Form Fields & Manager imports
import 'package:notification/config/dependency_injection/register_offer_notification_form_fields_get_it_di.dart';
import 'package:notification/config/dependency_injection/register_notification_form_fields_get_it_di.dart';

void registerNotificationGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Notification Dependency Injection ----------------

  // 🗄 Data Sources

  registerNotificationGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveNotification>(() => SaveNotification(sl()));
  sl.registerLazySingleton<UpdateNotification>(() => UpdateNotification(sl()));
  sl.registerLazySingleton<DeleteNotification>(() => DeleteNotification(sl()));

  sl.registerLazySingleton<GetStreamAllNotifications>(
      () => GetStreamAllNotifications(sl()));

  // 🖼 Image Use Cases
  sl.registerLazySingleton<UploadNotificationImage>(
      () => UploadNotificationImage(sl()));
  sl.registerLazySingleton<DeleteNotificationImage>(
      () => DeleteNotificationImage(sl()));

  // 🎯 Form Fields & Manager register
  registerOfferNotificationFormFieldsGetItDI();
  registerNotificationFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<NotificationDataManager>(
    () => NotificationDataManager(
      saveNotification: sl<SaveNotification>(),
      updateNotification: sl<UpdateNotification>(),
      deleteNotification: sl<DeleteNotification>(),
    ),
  );

  // 🖼 Image Manager
  sl.registerLazySingleton<NotificationImageManager>(
    () => NotificationImageManager(
      uploadNotificationImage: sl<UploadNotificationImage>(),
      deleteNotificationImage: sl<DeleteNotificationImage>(),
    ),
  );

  sl.registerFactory<NotificationImageStateManager>(
    () => NotificationImageStateManager(
      notificationDataBuilder: sl<INotificationDataBuilder>(),
      notificationImageManager: sl<NotificationImageManager>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<INotificationDataBuilder>(
      () => NotificationDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeNotificationGetItDI();

  // 📡 View Models

  sl.registerFactory<NotificationListCubit>(() => NotificationListCubit(
      getStreamAllNotifications: sl<GetStreamAllNotifications>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<NotificationSelectionCubit>(
      () => NotificationSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<NotificationDeleteCubit>(
    () => NotificationDeleteCubit(
      notificationFormManager: sl<NotificationFormManager>(),
      notificationDataBuilder: sl<INotificationDataBuilder>(),
      notificationDataManager: sl<NotificationDataManager>(),
      notificationImageStateManager: sl<NotificationImageStateManager>(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditNotificationCubit>(
    () => EditNotificationCubit(
      notificationDataBuilder: sl<INotificationDataBuilder>(),
      notificationFormManager: sl<NotificationFormManager>(),
      notificationDataManager: sl<NotificationDataManager>(),
      notificationImageStateManager: sl<NotificationImageStateManager>(),
    ),
  );
}
