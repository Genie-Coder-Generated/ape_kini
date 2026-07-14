import 'package:document/data/enums/document_type.dart';

import 'package:document/data/enums/document_status.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:document/constants/document_di_keys.dart';
import 'package:document/applications/managers/document_form_manager.dart';

void registerDocumentFormFieldsGetItDI() {
  // 🎯 Document Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: DocumentDIKeys.documentImageFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DocumentDIKeys.documentNumberFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: DocumentDIKeys.expiryDateFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: DocumentDIKeys.verifiedAtFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<DocumentType>>(
    () => EnumOptionCubit<DocumentType>(),
    instanceName: DocumentDIKeys.documentTypeFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<DocumentStatus>>(
    () => EnumOptionCubit<DocumentStatus>(),
    instanceName: DocumentDIKeys.statusFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DocumentDIKeys.notesFieldCubit,
  );

  // 🛠 Managers
  // 📋 Document Form Manager
  sl.registerLazySingleton<DocumentFormManager>(
    () => DocumentFormManager(
      documentImageFieldCubit: sl<ImageFieldCubit>(
          instanceName: DocumentDIKeys.documentImageFieldCubit),
      documentNumberFieldCubit: sl<TextFieldCubit>(
          instanceName: DocumentDIKeys.documentNumberFieldCubit),
      expiryDateFieldCubit:
          sl<DateTimeCubit>(instanceName: DocumentDIKeys.expiryDateFieldCubit),
      verifiedAtFieldCubit:
          sl<DateTimeCubit>(instanceName: DocumentDIKeys.verifiedAtFieldCubit),
      documentTypeFieldCubit: sl<EnumOptionCubit<DocumentType>>(
        instanceName: DocumentDIKeys.documentTypeFieldCubit,
      ),
      statusFieldCubit: sl<EnumOptionCubit<DocumentStatus>>(
        instanceName: DocumentDIKeys.statusFieldCubit,
      ),
      notesFieldCubit:
          sl<TextFieldCubit>(instanceName: DocumentDIKeys.notesFieldCubit),
    ),
  );
}
