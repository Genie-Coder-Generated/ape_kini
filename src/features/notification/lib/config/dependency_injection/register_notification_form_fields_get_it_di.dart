import 'package:notification/data/enums/notification_type.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:notification/constants/notification_di_keys.dart';
import 'package:notification/applications/managers/notification_form_manager.dart';

void registerNotificationFormFieldsGetItDI() {
  // 🎯 Notification Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: NotificationDIKeys.imgUrlFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: NotificationDIKeys.titleFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: NotificationDIKeys.messageFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: NotificationDIKeys.isReadSwitchCubit,
  );

  sl.registerFactory<EnumOptionCubit<NotificationType>>(
    () => EnumOptionCubit<NotificationType>(),
    instanceName: NotificationDIKeys.notificationTypeFieldCubit,
  );

  // 🛠 Managers
  // 📋 Notification Form Manager
  sl.registerLazySingleton<NotificationFormManager>(
    () => NotificationFormManager(
      imgUrlFieldCubit: sl<ImageFieldCubit>(
          instanceName: NotificationDIKeys.imgUrlFieldCubit),
      titleFieldCubit:
          sl<TextFieldCubit>(instanceName: NotificationDIKeys.titleFieldCubit),
      messageFieldCubit: sl<TextFieldCubit>(
          instanceName: NotificationDIKeys.messageFieldCubit),
      isReadSwitchCubit:
          sl<SwitchCubit>(instanceName: NotificationDIKeys.isReadSwitchCubit),
      notificationTypeFieldCubit: sl<EnumOptionCubit<NotificationType>>(
        instanceName: NotificationDIKeys.notificationTypeFieldCubit,
      ),
    ),
  );
}
