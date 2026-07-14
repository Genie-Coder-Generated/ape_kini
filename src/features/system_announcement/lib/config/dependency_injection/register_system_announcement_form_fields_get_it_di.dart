import 'package:system_announcement/data/enums/announcement_type.dart';

import 'package:system_announcement/data/enums/target_audience.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:system_announcement/constants/system_announcement_di_keys.dart';
import 'package:system_announcement/applications/managers/system_announcement_form_manager.dart';

void registerSystemAnnouncementFormFieldsGetItDI() {
  // 🎯 SystemAnnouncement Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SystemAnnouncementDIKeys.titleFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: SystemAnnouncementDIKeys.isActiveSwitchCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: SystemAnnouncementDIKeys.startAtFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: SystemAnnouncementDIKeys.endAtFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<AnnouncementType>>(
    () => EnumOptionCubit<AnnouncementType>(),
    instanceName: SystemAnnouncementDIKeys.announcementTypeFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<TargetAudience>>(
    () => EnumOptionCubit<TargetAudience>(),
    instanceName: SystemAnnouncementDIKeys.targetAudienceFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SystemAnnouncementDIKeys.messageFieldCubit,
  );

  // 🛠 Managers
  // 📋 SystemAnnouncement Form Manager
  sl.registerLazySingleton<SystemAnnouncementFormManager>(
    () => SystemAnnouncementFormManager(
      titleFieldCubit: sl<TextFieldCubit>(
          instanceName: SystemAnnouncementDIKeys.titleFieldCubit),
      isActiveSwitchCubit: sl<SwitchCubit>(
          instanceName: SystemAnnouncementDIKeys.isActiveSwitchCubit),
      startAtFieldCubit: sl<DateTimeCubit>(
          instanceName: SystemAnnouncementDIKeys.startAtFieldCubit),
      endAtFieldCubit: sl<DateTimeCubit>(
          instanceName: SystemAnnouncementDIKeys.endAtFieldCubit),
      announcementTypeFieldCubit: sl<EnumOptionCubit<AnnouncementType>>(
        instanceName: SystemAnnouncementDIKeys.announcementTypeFieldCubit,
      ),
      targetAudienceFieldCubit: sl<EnumOptionCubit<TargetAudience>>(
        instanceName: SystemAnnouncementDIKeys.targetAudienceFieldCubit,
      ),
      messageFieldCubit: sl<TextFieldCubit>(
          instanceName: SystemAnnouncementDIKeys.messageFieldCubit),
    ),
  );
}
