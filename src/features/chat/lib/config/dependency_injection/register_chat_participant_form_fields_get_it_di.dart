import 'package:chat/data/enums/chat_role.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:chat/constants/chat_participant_di_keys.dart';
import 'package:chat/applications/managers/chat_participant_form_manager.dart';

void registerChatParticipantFormFieldsGetItDI() {
  // 🎯 ChatParticipant Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ChatParticipantDIKeys.unreadCountFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: ChatParticipantDIKeys.isMutedSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: ChatParticipantDIKeys.isArchivedSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: ChatParticipantDIKeys.isBlockedSwitchCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: ChatParticipantDIKeys.joinedAtFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<ChatRole>>(
    () => EnumOptionCubit<ChatRole>(),
    instanceName: ChatParticipantDIKeys.roleFieldCubit,
  );

  // 🛠 Managers
  // 📋 ChatParticipant Form Manager
  sl.registerLazySingleton<ChatParticipantFormManager>(
    () => ChatParticipantFormManager(
      unreadCountFieldCubit: sl<TextFieldCubit>(
          instanceName: ChatParticipantDIKeys.unreadCountFieldCubit),
      isMutedSwitchCubit: sl<SwitchCubit>(
          instanceName: ChatParticipantDIKeys.isMutedSwitchCubit),
      isArchivedSwitchCubit: sl<SwitchCubit>(
          instanceName: ChatParticipantDIKeys.isArchivedSwitchCubit),
      isBlockedSwitchCubit: sl<SwitchCubit>(
          instanceName: ChatParticipantDIKeys.isBlockedSwitchCubit),
      joinedAtFieldCubit: sl<DateTimeCubit>(
          instanceName: ChatParticipantDIKeys.joinedAtFieldCubit),
      roleFieldCubit: sl<EnumOptionCubit<ChatRole>>(
        instanceName: ChatParticipantDIKeys.roleFieldCubit,
      ),
    ),
  );
}
