import 'package:issue/data/enums/issue_type.dart';

import 'package:issue/data/enums/issue_priority.dart';

import 'package:issue/data/enums/issue_status.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:issue/constants/issue_di_keys.dart';
import 'package:issue/applications/managers/issue_form_manager.dart';

void registerIssueFormFieldsGetItDI() {
  // 🎯 Issue Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: IssueDIKeys.screenshotUrlFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: IssueDIKeys.resolvedAtFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<IssueType>>(
    () => EnumOptionCubit<IssueType>(),
    instanceName: IssueDIKeys.issueTypeFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<IssuePriority>>(
    () => EnumOptionCubit<IssuePriority>(),
    instanceName: IssueDIKeys.priorityFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<IssueStatus>>(
    () => EnumOptionCubit<IssueStatus>(),
    instanceName: IssueDIKeys.statusFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: IssueDIKeys.descriptionFieldCubit,
  );

  // 🛠 Managers
  // 📋 Issue Form Manager
  sl.registerLazySingleton<IssueFormManager>(
    () => IssueFormManager(
      screenshotUrlFieldCubit: sl<ImageFieldCubit>(
          instanceName: IssueDIKeys.screenshotUrlFieldCubit),
      resolvedAtFieldCubit:
          sl<DateTimeCubit>(instanceName: IssueDIKeys.resolvedAtFieldCubit),
      issueTypeFieldCubit: sl<EnumOptionCubit<IssueType>>(
        instanceName: IssueDIKeys.issueTypeFieldCubit,
      ),
      priorityFieldCubit: sl<EnumOptionCubit<IssuePriority>>(
        instanceName: IssueDIKeys.priorityFieldCubit,
      ),
      statusFieldCubit: sl<EnumOptionCubit<IssueStatus>>(
        instanceName: IssueDIKeys.statusFieldCubit,
      ),
      descriptionFieldCubit:
          sl<TextFieldCubit>(instanceName: IssueDIKeys.descriptionFieldCubit),
    ),
  );
}
