// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_system_announcement_get_it_di.dart';
import 'register_system_announcement_form_fields_get_it_di.dart';

import 'register_system_announcement_get_it_di_fire_store_data_source.dart';

import 'package:system_announcement/system_announcement.dart';
import 'package:system_announcement/constants/system_announcement_di_keys.dart';

import 'package:system_announcement/applications/data/builders/i_builder/i_system_announcement_data_builder.dart';
import 'package:system_announcement/applications/data/builders/system_announcement_data_builder.dart';

import 'package:system_announcement/applications/managers/system_announcement_data_manager.dart';
import 'package:system_announcement/applications/managers/system_announcement_form_manager.dart';

import 'package:system_announcement/domain/usecases/save_system_announcement.dart';
import 'package:system_announcement/domain/usecases/update_system_announcement.dart';
import 'package:system_announcement/domain/usecases/delete_system_announcement.dart';

import 'package:system_announcement/domain/usecases/get_stream_all_system_announcements.dart';

import 'package:system_announcement/view_models/system_announcement_list_cubit/system_announcement_list_cubit.dart';
import 'package:system_announcement/view_models/system_announcement_selection_cubit/system_announcement_selection_cubit.dart';
import 'package:system_announcement/view_models/edit_system_announcement_cubit/edit_system_announcement_cubit.dart';
import 'package:system_announcement/view_models/system_announcement_delete_cubit/system_announcement_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:system_announcement/config/dependency_injection/register_announcement_attachment_form_fields_get_it_di.dart';
import 'package:system_announcement/config/dependency_injection/register_system_announcement_form_fields_get_it_di.dart';

void registerSystemAnnouncementGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- SystemAnnouncement Dependency Injection ----------------

  // 🗄 Data Sources

  registerSystemAnnouncementGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveSystemAnnouncement>(
      () => SaveSystemAnnouncement(sl()));
  sl.registerLazySingleton<UpdateSystemAnnouncement>(
      () => UpdateSystemAnnouncement(sl()));
  sl.registerLazySingleton<DeleteSystemAnnouncement>(
      () => DeleteSystemAnnouncement(sl()));

  sl.registerLazySingleton<GetStreamAllSystemAnnouncements>(
      () => GetStreamAllSystemAnnouncements(sl()));

  // 🎯 Form Fields & Manager register
  registerAnnouncementAttachmentFormFieldsGetItDI();
  registerSystemAnnouncementFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<SystemAnnouncementDataManager>(
    () => SystemAnnouncementDataManager(
      saveSystemAnnouncement: sl<SaveSystemAnnouncement>(),
      updateSystemAnnouncement: sl<UpdateSystemAnnouncement>(),
      deleteSystemAnnouncement: sl<DeleteSystemAnnouncement>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<ISystemAnnouncementDataBuilder>(
      () => SystemAnnouncementDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeSystemAnnouncementGetItDI();

  // 📡 View Models

  sl.registerFactory<SystemAnnouncementListCubit>(() =>
      SystemAnnouncementListCubit(
          getStreamAllSystemAnnouncements:
              sl<GetStreamAllSystemAnnouncements>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<SystemAnnouncementSelectionCubit>(
      () => SystemAnnouncementSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<SystemAnnouncementDeleteCubit>(
    () => SystemAnnouncementDeleteCubit(
      systemAnnouncementFormManager: sl<SystemAnnouncementFormManager>(),
      systemAnnouncementDataBuilder: sl<ISystemAnnouncementDataBuilder>(),
      systemAnnouncementDataManager: sl<SystemAnnouncementDataManager>(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditSystemAnnouncementCubit>(
    () => EditSystemAnnouncementCubit(
      systemAnnouncementDataBuilder: sl<ISystemAnnouncementDataBuilder>(),
      systemAnnouncementFormManager: sl<SystemAnnouncementFormManager>(),
      systemAnnouncementDataManager: sl<SystemAnnouncementDataManager>(),
    ),
  );
}
