import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:issue/constants/issue_attachment_di_keys.dart';
import 'package:issue/applications/managers/issue_attachment_form_manager.dart';

void registerIssueAttachmentFormFieldsGetItDI() {
  // 🎯 IssueAttachment Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: IssueAttachmentDIKeys.fileUrlFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: IssueAttachmentDIKeys.fileTypeFieldCubit,
  );

  // 🛠 Managers
  // 📋 IssueAttachment Form Manager
  sl.registerLazySingleton<IssueAttachmentFormManager>(
    () => IssueAttachmentFormManager(
      fileUrlFieldCubit: sl<ImageFieldCubit>(
          instanceName: IssueAttachmentDIKeys.fileUrlFieldCubit),
      fileTypeFieldCubit: sl<TextFieldCubit>(
          instanceName: IssueAttachmentDIKeys.fileTypeFieldCubit),
    ),
  );
}
