import 'package:measurement/data/enums/measurement_type.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:measurement/constants/measurement_di_keys.dart';
import 'package:measurement/applications/managers/measurement_form_manager.dart';

void registerMeasurementFormFieldsGetItDI() {
  // 🎯 Measurement Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: MeasurementDIKeys.baseUnitFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<MeasurementType>>(
    () => EnumOptionCubit<MeasurementType>(),
    instanceName: MeasurementDIKeys.nameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: MeasurementDIKeys.descriptionFieldCubit,
  );

  // 🛠 Managers
  // 📋 Measurement Form Manager
  sl.registerLazySingleton<MeasurementFormManager>(
    () => MeasurementFormManager(
      baseUnitFieldCubit: sl<TextFieldCubit>(
          instanceName: MeasurementDIKeys.baseUnitFieldCubit),
      nameFieldCubit: sl<EnumOptionCubit<MeasurementType>>(
        instanceName: MeasurementDIKeys.nameFieldCubit,
      ),
      descriptionFieldCubit: sl<TextFieldCubit>(
          instanceName: MeasurementDIKeys.descriptionFieldCubit),
    ),
  );
}
