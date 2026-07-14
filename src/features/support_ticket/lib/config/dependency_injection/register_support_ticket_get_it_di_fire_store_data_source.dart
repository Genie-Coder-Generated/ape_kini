import 'package:support_ticket/data/data_sources/fire_store_data_sources/support_ticket_service_fire_store_data_source_impl.dart';
import 'package:support_ticket/data/data_sources/fire_store_data_sources/i_data_sources/i_support_ticket_service_fire_store_data_source.dart';
import 'package:support_ticket/domain/repositories/support_ticket_repository_fire_store_data_source_impl.dart';
import 'package:support_ticket/domain/repositories/i_repositories/i_support_ticket_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:support_ticket/support_ticket.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

import 'package:support_ticket/data/data_sources/fire_storage_data_sources/i_data_sources/i_support_ticket_image_service.dart';
import 'package:support_ticket/data/data_sources/fire_storage_data_sources/support_ticket_image_service_fire_storage_data_source_impl.dart';
import 'package:support_ticket/domain/repositories/i_repositories/i_support_ticket_image_repository.dart';
import 'package:support_ticket/domain/repositories/support_ticket_image_repository_fire_storage_data_source_impl.dart';
import 'package:support_ticket/domain/usecases/delete_support_ticket_image.dart';
import 'package:support_ticket/domain/usecases/upload_support_ticket_image.dart';

void registerSupportTicketGetItDIFireStoreDataSource() {
  /// ----------------- SupportTicket Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<ISupportTicketServiceFireStoreDataSource>(() =>
      SupportTicketServiceFireStoreDataSourceImpl(
          iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<ISupportTicketRepository>(() =>
      SupportTicketRepositoryFireStoreDataSourceImpl(
          iAuthStateServiceFirebaseAuthDataSource: sl(),
          iSupportTicketServiceFireStoreDataSource: sl()));

  // Image Service
  sl.registerLazySingleton<ISupportTicketImageService>(() =>
      SupportTicketImageServiceFireStorageDataSourceImpl(
          iFireStorageService: sl()));

  // Image Repository
  sl.registerLazySingleton<ISupportTicketImageRepository>(
      () => SupportTicketImageRepositoryFireStorageDataSourceImpl(
            iAuthStateServiceFirebaseAuthDataSource: sl(),
            iSupportTicketImageService: sl(),
            iSupportTicketServiceFireStoreDataSource: sl(),
          ));
}
