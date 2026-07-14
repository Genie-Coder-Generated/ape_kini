import 'package:message/data/enums/message_type.dart';

import 'package:message/data/enums/message_delivery_status.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:message/constants/message_di_keys.dart';
import 'package:message/applications/managers/message_form_manager.dart';

void registerMessageFormFieldsGetItDI() {
  // 🎯 Message Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: MessageDIKeys.contentFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: MessageDIKeys.replyToMessageContentFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: MessageDIKeys.isEditedSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: MessageDIKeys.isDeletedSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: MessageDIKeys.isFlaggedSwitchCubit,
  );

  sl.registerFactory<EnumOptionCubit<MessageType>>(
    () => EnumOptionCubit<MessageType>(),
    instanceName: MessageDIKeys.messageTypeFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<MessageDeliveryStatus>>(
    () => EnumOptionCubit<MessageDeliveryStatus>(),
    instanceName: MessageDIKeys.messageDeliveryStatusFieldCubit,
  );

  // 🛠 Managers
  // 📋 Message Form Manager
  sl.registerLazySingleton<MessageFormManager>(
    () => MessageFormManager(
      contentFieldCubit:
          sl<TextFieldCubit>(instanceName: MessageDIKeys.contentFieldCubit),
      replyToMessageContentFieldCubit: sl<TextFieldCubit>(
          instanceName: MessageDIKeys.replyToMessageContentFieldCubit),
      isEditedSwitchCubit:
          sl<SwitchCubit>(instanceName: MessageDIKeys.isEditedSwitchCubit),
      isDeletedSwitchCubit:
          sl<SwitchCubit>(instanceName: MessageDIKeys.isDeletedSwitchCubit),
      isFlaggedSwitchCubit:
          sl<SwitchCubit>(instanceName: MessageDIKeys.isFlaggedSwitchCubit),
      messageTypeFieldCubit: sl<EnumOptionCubit<MessageType>>(
        instanceName: MessageDIKeys.messageTypeFieldCubit,
      ),
      messageDeliveryStatusFieldCubit:
          sl<EnumOptionCubit<MessageDeliveryStatus>>(
        instanceName: MessageDIKeys.messageDeliveryStatusFieldCubit,
      ),
    ),
  );
}
