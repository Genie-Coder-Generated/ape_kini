import 'package:message/data/enums/message_type.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:chat/constants/chat_message_snapshot_di_keys.dart';
import 'package:chat/applications/managers/chat_message_snapshot_form_manager.dart';

void registerChatMessageSnapshotFormFieldsGetItDI() {
  // 🎯 ChatMessageSnapshot Form Field Cubits

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: ChatMessageSnapshotDIKeys.sentAtFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<MessageType>>(
    () => EnumOptionCubit<MessageType>(),
    instanceName: ChatMessageSnapshotDIKeys.messageTypeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ChatMessageSnapshotDIKeys.contentPreviewFieldCubit,
  );

  // 🛠 Managers
  // 📋 ChatMessageSnapshot Form Manager
  sl.registerLazySingleton<ChatMessageSnapshotFormManager>(
    () => ChatMessageSnapshotFormManager(
      sentAtFieldCubit: sl<DateTimeCubit>(
          instanceName: ChatMessageSnapshotDIKeys.sentAtFieldCubit),
      messageTypeFieldCubit: sl<EnumOptionCubit<MessageType>>(
        instanceName: ChatMessageSnapshotDIKeys.messageTypeFieldCubit,
      ),
      contentPreviewFieldCubit: sl<TextFieldCubit>(
          instanceName: ChatMessageSnapshotDIKeys.contentPreviewFieldCubit),
    ),
  );
}
