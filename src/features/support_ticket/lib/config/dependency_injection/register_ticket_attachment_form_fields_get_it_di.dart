import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:support_ticket/constants/ticket_attachment_di_keys.dart';
import 'package:support_ticket/applications/managers/ticket_attachment_form_manager.dart';

void registerTicketAttachmentFormFieldsGetItDI() {
  // 🎯 TicketAttachment Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: TicketAttachmentDIKeys.fileUrlFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: TicketAttachmentDIKeys.fileTypeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: TicketAttachmentDIKeys.fileNameFieldCubit,
  );

  // 🛠 Managers
  // 📋 TicketAttachment Form Manager
  sl.registerLazySingleton<TicketAttachmentFormManager>(
    () => TicketAttachmentFormManager(
      fileUrlFieldCubit: sl<ImageFieldCubit>(
          instanceName: TicketAttachmentDIKeys.fileUrlFieldCubit),
      fileTypeFieldCubit: sl<TextFieldCubit>(
          instanceName: TicketAttachmentDIKeys.fileTypeFieldCubit),
      fileNameFieldCubit: sl<TextFieldCubit>(
          instanceName: TicketAttachmentDIKeys.fileNameFieldCubit),
    ),
  );
}
