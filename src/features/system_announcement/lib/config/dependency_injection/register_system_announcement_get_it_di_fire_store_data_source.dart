import 'package:system_announcement/data/data_sources/fire_store_data_sources/system_announcement_service_fire_store_data_source_impl.dart';
import 'package:system_announcement/data/data_sources/fire_store_data_sources/i_data_sources/i_system_announcement_service_fire_store_data_source.dart';
import 'package:system_announcement/domain/repositories/system_announcement_repository_fire_store_data_source_impl.dart';
import 'package:system_announcement/domain/repositories/i_repositories/i_system_announcement_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:system_announcement/system_announcement.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerSystemAnnouncementGetItDIFireStoreDataSource() {
  /// ----------------- SystemAnnouncement Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<ISystemAnnouncementServiceFireStoreDataSource>(() =>
      SystemAnnouncementServiceFireStoreDataSourceImpl(
          iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<ISystemAnnouncementRepository>(() =>
      SystemAnnouncementRepositoryFireStoreDataSourceImpl(
          iSystemAnnouncementServiceFireStoreDataSource: sl()));
}
