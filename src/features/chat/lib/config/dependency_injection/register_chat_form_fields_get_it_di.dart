import 'package:chat/data/enums/chat_type.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:chat/constants/chat_di_keys.dart';
import 'package:chat/applications/managers/chat_form_manager.dart';

void registerChatFormFieldsGetItDI() {
  // 🎯 Chat Form Field Cubits

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: ChatDIKeys.isActiveSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: ChatDIKeys.isDeletedSwitchCubit,
  );

  sl.registerFactory<EnumOptionCubit<ChatType>>(
    () => EnumOptionCubit<ChatType>(),
    instanceName: ChatDIKeys.chatTypeFieldCubit,
  );

  // 🛠 Managers
  // 📋 Chat Form Manager
  sl.registerLazySingleton<ChatFormManager>(
    () => ChatFormManager(
      isActiveSwitchCubit:
          sl<SwitchCubit>(instanceName: ChatDIKeys.isActiveSwitchCubit),
      isDeletedSwitchCubit:
          sl<SwitchCubit>(instanceName: ChatDIKeys.isDeletedSwitchCubit),
      chatTypeFieldCubit: sl<EnumOptionCubit<ChatType>>(
        instanceName: ChatDIKeys.chatTypeFieldCubit,
      ),
    ),
  );
}
