import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:due/constants/due_di_keys.dart';
import 'package:due/applications/managers/due_form_manager.dart';

void registerDueFormFieldsGetItDI() {
  // 🎯 Due Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: DueDIKeys.imgUrlFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DueDIKeys.detailsFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PositiveNumberValidator>(),
    ),
    instanceName: DueDIKeys.amountFieldCubit,
  );

  // 🛠 Managers
  // 📋 Due Form Manager
  sl.registerLazySingleton<DueFormManager>(
    () => DueFormManager(
      imgUrlFieldCubit:
          sl<ImageFieldCubit>(instanceName: DueDIKeys.imgUrlFieldCubit),
      detailsFieldCubit:
          sl<TextFieldCubit>(instanceName: DueDIKeys.detailsFieldCubit),
      amountFieldCubit:
          sl<TextFieldCubit>(instanceName: DueDIKeys.amountFieldCubit),
    ),
  );
}
