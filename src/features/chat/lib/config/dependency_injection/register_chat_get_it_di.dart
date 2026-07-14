// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_chat_get_it_di.dart';
import 'register_chat_form_fields_get_it_di.dart';

import 'register_chat_get_it_di_fire_store_data_source.dart';

import 'package:chat/chat.dart';
import 'package:chat/constants/chat_di_keys.dart';

import 'package:chat/applications/data/builders/i_builder/i_chat_data_builder.dart';
import 'package:chat/applications/data/builders/chat_data_builder.dart';

import 'package:chat/applications/managers/chat_data_manager.dart';
import 'package:chat/applications/managers/chat_form_manager.dart';

import 'package:chat/domain/usecases/save_chat.dart';
import 'package:chat/domain/usecases/update_chat.dart';
import 'package:chat/domain/usecases/delete_chat.dart';

import 'package:chat/domain/usecases/get_stream_all_chats.dart';

import 'package:chat/view_models/chat_list_cubit/chat_list_cubit.dart';
import 'package:chat/view_models/chat_selection_cubit/chat_selection_cubit.dart';
import 'package:chat/view_models/edit_chat_cubit/edit_chat_cubit.dart';
import 'package:chat/view_models/chat_delete_cubit/chat_delete_cubit.dart';

import 'package:chat/view_models/chat_search_cubit/chat_search_cubit.dart';

// Form Fields & Manager imports
import 'package:chat/config/dependency_injection/register_chat_message_snapshot_form_fields_get_it_di.dart';
import 'package:chat/config/dependency_injection/register_group_info_form_fields_get_it_di.dart';
import 'package:chat/config/dependency_injection/register_chat_participant_form_fields_get_it_di.dart';
import 'package:chat/config/dependency_injection/register_chat_form_fields_get_it_di.dart';

void registerChatGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Chat Dependency Injection ----------------

  // 🗄 Data Sources

  registerChatGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveChat>(() => SaveChat(sl()));
  sl.registerLazySingleton<UpdateChat>(() => UpdateChat(sl()));
  sl.registerLazySingleton<DeleteChat>(() => DeleteChat(sl()));

  sl.registerLazySingleton<GetStreamAllChats>(() => GetStreamAllChats(sl()));

  // 🎯 Form Fields & Manager register
  registerChatMessageSnapshotFormFieldsGetItDI();
  registerGroupInfoFormFieldsGetItDI();
  registerChatParticipantFormFieldsGetItDI();
  registerChatFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<ChatDataManager>(
    () => ChatDataManager(
      saveChat: sl<SaveChat>(),
      updateChat: sl<UpdateChat>(),
      deleteChat: sl<DeleteChat>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IChatDataBuilder>(() => ChatDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeChatGetItDI();

  // 📡 View Models

  sl.registerLazySingleton<ChatListCubit>(
      () => ChatListCubit(getStreamAllChats: sl<GetStreamAllChats>()));
  sl.registerFactory<ChatSearchCubit>(
      () => ChatSearchCubit(chatListCubit: sl<ChatListCubit>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<ChatSelectionCubit>(() => ChatSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<ChatDeleteCubit>(
    () => ChatDeleteCubit(
      chatFormManager: sl<ChatFormManager>(),
      chatDataBuilder: sl<IChatDataBuilder>(),
      chatDataManager: sl<ChatDataManager>(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditChatCubit>(
    () => EditChatCubit(
      chatDataBuilder: sl<IChatDataBuilder>(),
      chatFormManager: sl<ChatFormManager>(),
      chatDataManager: sl<ChatDataManager>(),
    ),
  );
}
