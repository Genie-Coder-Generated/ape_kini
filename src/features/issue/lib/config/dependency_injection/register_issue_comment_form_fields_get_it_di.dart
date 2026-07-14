import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:issue/constants/issue_comment_di_keys.dart';
import 'package:issue/applications/managers/issue_comment_form_manager.dart';

void registerIssueCommentFormFieldsGetItDI() {
  // 🎯 IssueComment Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: IssueCommentDIKeys.messageFieldCubit,
  );

  // 🛠 Managers
  // 📋 IssueComment Form Manager
  sl.registerLazySingleton<IssueCommentFormManager>(
    () => IssueCommentFormManager(
      messageFieldCubit: sl<TextFieldCubit>(
          instanceName: IssueCommentDIKeys.messageFieldCubit),
    ),
  );
}
