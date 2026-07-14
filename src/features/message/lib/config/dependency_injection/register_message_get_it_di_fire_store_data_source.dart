import 'package:message/data/data_sources/fire_store_data_sources/message_service_fire_store_data_source_impl.dart';
import 'package:message/data/data_sources/fire_store_data_sources/i_data_sources/i_message_service_fire_store_data_source.dart';
import 'package:message/domain/repositories/message_repository_fire_store_data_source_impl.dart';
import 'package:message/domain/repositories/i_repositories/i_message_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:message/message.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerMessageGetItDIFireStoreDataSource() {
  /// ----------------- Message Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IMessageServiceFireStoreDataSource>(() =>
      MessageServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IMessageRepository>(() =>
      MessageRepositoryFireStoreDataSourceImpl(
          iMessageServiceFireStoreDataSource: sl()));
}
