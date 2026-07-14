// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_message_get_it_di.dart';
import 'register_message_form_fields_get_it_di.dart';

import 'register_message_get_it_di_fire_store_data_source.dart';

import 'package:message/message.dart';
import 'package:message/constants/message_di_keys.dart';

import 'package:message/applications/data/builders/i_builder/i_message_data_builder.dart';
import 'package:message/applications/data/builders/message_data_builder.dart';

import 'package:message/applications/managers/message_data_manager.dart';
import 'package:message/applications/managers/message_form_manager.dart';

import 'package:message/domain/usecases/save_message.dart';
import 'package:message/domain/usecases/update_message.dart';
import 'package:message/domain/usecases/delete_message.dart';

import 'package:message/domain/usecases/get_stream_all_messages.dart';

import 'package:message/view_models/message_list_cubit/message_list_cubit.dart';
import 'package:message/view_models/message_selection_cubit/message_selection_cubit.dart';
import 'package:message/view_models/edit_message_cubit/edit_message_cubit.dart';
import 'package:message/view_models/message_delete_cubit/message_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:message/config/dependency_injection/register_message_reaction_form_fields_get_it_di.dart';
import 'package:message/config/dependency_injection/register_media_payload_form_fields_get_it_di.dart';
import 'package:message/config/dependency_injection/register_message_form_fields_get_it_di.dart';

void registerMessageGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Message Dependency Injection ----------------

  // 🗄 Data Sources

  registerMessageGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveMessage>(() => SaveMessage(sl()));
  sl.registerLazySingleton<UpdateMessage>(() => UpdateMessage(sl()));
  sl.registerLazySingleton<DeleteMessage>(() => DeleteMessage(sl()));

  sl.registerLazySingleton<GetStreamAllMessages>(
      () => GetStreamAllMessages(sl()));

  // 🎯 Form Fields & Manager register
  registerMessageReactionFormFieldsGetItDI();
  registerMediaPayloadFormFieldsGetItDI();
  registerMessageFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<MessageDataManager>(
    () => MessageDataManager(
      saveMessage: sl<SaveMessage>(),
      updateMessage: sl<UpdateMessage>(),
      deleteMessage: sl<DeleteMessage>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IMessageDataBuilder>(() => MessageDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeMessageGetItDI();

  // 📡 View Models

  sl.registerFactory<MessageListCubit>(() => MessageListCubit(
      chatSelectionCubit: sl(),
      getStreamAllMessages: sl<GetStreamAllMessages>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<MessageSelectionCubit>(
      () => MessageSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<MessageDeleteCubit>(
    () => MessageDeleteCubit(
      messageFormManager: sl<MessageFormManager>(),
      messageDataBuilder: sl<IMessageDataBuilder>(),
      messageDataManager: sl<MessageDataManager>(),
      chatSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditMessageCubit>(
    () => EditMessageCubit(
      messageDataBuilder: sl<IMessageDataBuilder>(),
      messageFormManager: sl<MessageFormManager>(),
      messageDataManager: sl<MessageDataManager>(),
      chatSelectionCubit: sl(),
    ),
  );
}
