import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:document/constants/document_verification_di_keys.dart';
import 'package:document/applications/managers/document_verification_form_manager.dart';

void registerDocumentVerificationFormFieldsGetItDI() {
  // 🎯 DocumentVerification Form Field Cubits

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: DocumentVerificationDIKeys.verifiedAtFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DocumentVerificationDIKeys.notesFieldCubit,
  );

  // 🛠 Managers
  // 📋 DocumentVerification Form Manager
  sl.registerLazySingleton<DocumentVerificationFormManager>(
    () => DocumentVerificationFormManager(
      verifiedAtFieldCubit: sl<DateTimeCubit>(
          instanceName: DocumentVerificationDIKeys.verifiedAtFieldCubit),
      notesFieldCubit: sl<TextFieldCubit>(
          instanceName: DocumentVerificationDIKeys.notesFieldCubit),
    ),
  );
}
