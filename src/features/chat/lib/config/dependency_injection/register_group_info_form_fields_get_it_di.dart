import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:chat/constants/group_info_di_keys.dart';
import 'package:chat/applications/managers/group_info_form_manager.dart';

void registerGroupInfoFormFieldsGetItDI() {
  // 🎯 GroupInfo Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: GroupInfoDIKeys.imageUrlFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: GroupInfoDIKeys.titleFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: GroupInfoDIKeys.descriptionFieldCubit,
  );

  // 🛠 Managers
  // 📋 GroupInfo Form Manager
  sl.registerLazySingleton<GroupInfoFormManager>(
    () => GroupInfoFormManager(
      imageUrlFieldCubit:
          sl<ImageFieldCubit>(instanceName: GroupInfoDIKeys.imageUrlFieldCubit),
      titleFieldCubit:
          sl<TextFieldCubit>(instanceName: GroupInfoDIKeys.titleFieldCubit),
      descriptionFieldCubit: sl<TextFieldCubit>(
          instanceName: GroupInfoDIKeys.descriptionFieldCubit),
    ),
  );
}
