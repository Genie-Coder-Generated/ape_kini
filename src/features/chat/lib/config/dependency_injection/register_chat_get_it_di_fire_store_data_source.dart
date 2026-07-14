import 'package:chat/data/data_sources/fire_store_data_sources/chat_service_fire_store_data_source_impl.dart';
import 'package:chat/data/data_sources/fire_store_data_sources/i_data_sources/i_chat_service_fire_store_data_source.dart';
import 'package:chat/domain/repositories/chat_repository_fire_store_data_source_impl.dart';
import 'package:chat/domain/repositories/i_repositories/i_chat_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:chat/chat.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerChatGetItDIFireStoreDataSource() {
  /// ----------------- Chat Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IChatServiceFireStoreDataSource>(
      () => ChatServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IChatRepository>(() =>
      ChatRepositoryFireStoreDataSourceImpl(
          iChatServiceFireStoreDataSource: sl()));
}
