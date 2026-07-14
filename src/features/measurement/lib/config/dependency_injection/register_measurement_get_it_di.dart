// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_measurement_get_it_di.dart';
import 'register_measurement_form_fields_get_it_di.dart';

import 'register_measurement_get_it_di_fire_store_data_source.dart';

import 'package:measurement/measurement.dart';
import 'package:measurement/constants/measurement_di_keys.dart';

import 'package:measurement/applications/data/builders/i_builder/i_measurement_data_builder.dart';
import 'package:measurement/applications/data/builders/measurement_data_builder.dart';

import 'package:measurement/applications/managers/measurement_data_manager.dart';
import 'package:measurement/applications/managers/measurement_form_manager.dart';

import 'package:measurement/domain/usecases/save_measurement.dart';
import 'package:measurement/domain/usecases/update_measurement.dart';
import 'package:measurement/domain/usecases/delete_measurement.dart';

import 'package:measurement/domain/usecases/get_all_measurements.dart';

import 'package:measurement/view_models/measurement_list_cubit/measurement_list_cubit.dart';
import 'package:measurement/view_models/measurement_selection_cubit/measurement_selection_cubit.dart';
import 'package:measurement/view_models/edit_measurement_cubit/edit_measurement_cubit.dart';
import 'package:measurement/view_models/measurement_delete_cubit/measurement_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:measurement/config/dependency_injection/register_measurement_form_fields_get_it_di.dart';

void registerMeasurementGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Measurement Dependency Injection ----------------

  // 🗄 Data Sources

  registerMeasurementGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveMeasurement>(() => SaveMeasurement(sl()));
  sl.registerLazySingleton<UpdateMeasurement>(() => UpdateMeasurement(sl()));
  sl.registerLazySingleton<DeleteMeasurement>(() => DeleteMeasurement(sl()));

  sl.registerLazySingleton<GetAllMeasurements>(() => GetAllMeasurements(sl()));

  // 🎯 Form Fields & Manager register
  registerMeasurementFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<MeasurementDataManager>(
    () => MeasurementDataManager(
      saveMeasurement: sl<SaveMeasurement>(),
      updateMeasurement: sl<UpdateMeasurement>(),
      deleteMeasurement: sl<DeleteMeasurement>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IMeasurementDataBuilder>(
      () => MeasurementDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeMeasurementGetItDI();

  // 📡 View Models

  sl.registerFactory<MeasurementListCubit>(
      () => MeasurementListCubit(getAllMeasurements: sl<GetAllMeasurements>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<MeasurementSelectionCubit>(
      () => MeasurementSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<MeasurementDeleteCubit>(
    () => MeasurementDeleteCubit(
      measurementFormManager: sl<MeasurementFormManager>(),
      measurementDataBuilder: sl<IMeasurementDataBuilder>(),
      measurementDataManager: sl<MeasurementDataManager>(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditMeasurementCubit>(
    () => EditMeasurementCubit(
      measurementDataBuilder: sl<IMeasurementDataBuilder>(),
      measurementFormManager: sl<MeasurementFormManager>(),
      measurementDataManager: sl<MeasurementDataManager>(),
    ),
  );
}
