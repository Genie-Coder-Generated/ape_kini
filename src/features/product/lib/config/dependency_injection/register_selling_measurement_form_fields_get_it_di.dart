import 'package:measurement/data/enums/measurement_type.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:product/constants/selling_measurement_di_keys.dart';
import 'package:product/applications/managers/selling_measurement_form_manager.dart';

void registerSellingMeasurementFormFieldsGetItDI() {
  // 🎯 SellingMeasurement Form Field Cubits

  sl.registerFactory<EnumOptionCubit<MeasurementType>>(
    () => EnumOptionCubit<MeasurementType>(),
    instanceName: SellingMeasurementDIKeys.nameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SellingMeasurementDIKeys.descriptionFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SellingMeasurementDIKeys.defaultUnitIdFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SellingMeasurementDIKeys.baseUnitIdFieldCubit,
  );

  // 🛠 Managers
  // 📋 SellingMeasurement Form Manager
  sl.registerLazySingleton<SellingMeasurementFormManager>(
    () => SellingMeasurementFormManager(
      nameFieldCubit: sl<EnumOptionCubit<MeasurementType>>(
        instanceName: SellingMeasurementDIKeys.nameFieldCubit,
      ),
      descriptionFieldCubit: sl<TextFieldCubit>(
          instanceName: SellingMeasurementDIKeys.descriptionFieldCubit),
      defaultUnitIdFieldCubit: sl<TextFieldCubit>(
          instanceName: SellingMeasurementDIKeys.defaultUnitIdFieldCubit),
      baseUnitIdFieldCubit: sl<TextFieldCubit>(
          instanceName: SellingMeasurementDIKeys.baseUnitIdFieldCubit),
    ),
  );
}
