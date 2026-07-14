import 'package:notification/data/enums/notification_type.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:notification/constants/offer_notification_di_keys.dart';
import 'package:notification/applications/managers/offer_notification_form_manager.dart';

void registerOfferNotificationFormFieldsGetItDI() {
  // 🎯 OfferNotification Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: OfferNotificationDIKeys.titleFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<NotificationType>>(
    () => EnumOptionCubit<NotificationType>(),
    instanceName: OfferNotificationDIKeys.notificationTypeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: OfferNotificationDIKeys.messageFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: OfferNotificationDIKeys.isReadSwitchCubit,
  );

  // 🛠 Managers
  // 📋 OfferNotification Form Manager
  sl.registerLazySingleton<OfferNotificationFormManager>(
    () => OfferNotificationFormManager(
      titleFieldCubit: sl<TextFieldCubit>(
          instanceName: OfferNotificationDIKeys.titleFieldCubit),
      notificationTypeFieldCubit: sl<EnumOptionCubit<NotificationType>>(
        instanceName: OfferNotificationDIKeys.notificationTypeFieldCubit,
      ),
      messageFieldCubit: sl<TextFieldCubit>(
          instanceName: OfferNotificationDIKeys.messageFieldCubit),
      isReadSwitchCubit: sl<SwitchCubit>(
          instanceName: OfferNotificationDIKeys.isReadSwitchCubit),
    ),
  );
}
