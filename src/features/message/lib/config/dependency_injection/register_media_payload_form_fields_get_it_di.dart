import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:message/constants/media_payload_di_keys.dart';
import 'package:message/applications/managers/media_payload_form_manager.dart';

void registerMediaPayloadFormFieldsGetItDI() {
  // 🎯 MediaPayload Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: MediaPayloadDIKeys.urlFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: MediaPayloadDIKeys.fileSizeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: MediaPayloadDIKeys.fileNameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: MediaPayloadDIKeys.mimeTypeFieldCubit,
  );

  // 🛠 Managers
  // 📋 MediaPayload Form Manager
  sl.registerLazySingleton<MediaPayloadFormManager>(
    () => MediaPayloadFormManager(
      urlFieldCubit:
          sl<ImageFieldCubit>(instanceName: MediaPayloadDIKeys.urlFieldCubit),
      fileSizeFieldCubit: sl<TextFieldCubit>(
          instanceName: MediaPayloadDIKeys.fileSizeFieldCubit),
      fileNameFieldCubit: sl<TextFieldCubit>(
          instanceName: MediaPayloadDIKeys.fileNameFieldCubit),
      mimeTypeFieldCubit: sl<TextFieldCubit>(
          instanceName: MediaPayloadDIKeys.mimeTypeFieldCubit),
    ),
  );
}
