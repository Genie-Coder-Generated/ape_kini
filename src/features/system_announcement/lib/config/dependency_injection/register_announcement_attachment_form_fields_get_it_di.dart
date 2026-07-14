import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:system_announcement/constants/announcement_attachment_di_keys.dart';
import 'package:system_announcement/applications/managers/announcement_attachment_form_manager.dart';

void registerAnnouncementAttachmentFormFieldsGetItDI() {
  // 🎯 AnnouncementAttachment Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: AnnouncementAttachmentDIKeys.fileUrlFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: AnnouncementAttachmentDIKeys.fileTypeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: AnnouncementAttachmentDIKeys.fileNameFieldCubit,
  );

  // 🛠 Managers
  // 📋 AnnouncementAttachment Form Manager
  sl.registerLazySingleton<AnnouncementAttachmentFormManager>(
    () => AnnouncementAttachmentFormManager(
      fileUrlFieldCubit: sl<ImageFieldCubit>(
          instanceName: AnnouncementAttachmentDIKeys.fileUrlFieldCubit),
      fileTypeFieldCubit: sl<TextFieldCubit>(
          instanceName: AnnouncementAttachmentDIKeys.fileTypeFieldCubit),
      fileNameFieldCubit: sl<TextFieldCubit>(
          instanceName: AnnouncementAttachmentDIKeys.fileNameFieldCubit),
    ),
  );
}
