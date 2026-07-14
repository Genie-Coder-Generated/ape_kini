// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_unit_get_it_di.dart';
import 'register_unit_form_fields_get_it_di.dart';

import 'register_unit_get_it_di_fire_store_data_source.dart';

import 'package:unit/unit.dart';
import 'package:unit/constants/unit_di_keys.dart';

import 'package:unit/applications/data/builders/i_builder/i_unit_data_builder.dart';
import 'package:unit/applications/data/builders/unit_data_builder.dart';

import 'package:unit/applications/managers/unit_data_manager.dart';
import 'package:unit/applications/managers/unit_form_manager.dart';

import 'package:unit/domain/usecases/save_unit.dart';
import 'package:unit/domain/usecases/update_unit.dart';
import 'package:unit/domain/usecases/delete_unit.dart';

import 'package:unit/domain/usecases/get_all_units.dart';

import 'package:unit/view_models/unit_list_cubit/unit_list_cubit.dart';
import 'package:unit/view_models/unit_selection_cubit/unit_selection_cubit.dart';
import 'package:unit/view_models/edit_unit_cubit/edit_unit_cubit.dart';
import 'package:unit/view_models/unit_delete_cubit/unit_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:unit/config/dependency_injection/register_unit_form_fields_get_it_di.dart';

void registerUnitGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Unit Dependency Injection ----------------

  // 🗄 Data Sources

  registerUnitGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveUnit>(() => SaveUnit(sl()));
  sl.registerLazySingleton<UpdateUnit>(() => UpdateUnit(sl()));
  sl.registerLazySingleton<DeleteUnit>(() => DeleteUnit(sl()));

  sl.registerLazySingleton<GetAllUnits>(() => GetAllUnits(sl()));

  // 🎯 Form Fields & Manager register
  registerUnitFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<UnitDataManager>(
    () => UnitDataManager(
      saveUnit: sl<SaveUnit>(),
      updateUnit: sl<UpdateUnit>(),
      deleteUnit: sl<DeleteUnit>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IUnitDataBuilder>(() => UnitDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeUnitGetItDI();

  // 📡 View Models

  sl.registerFactory<UnitListCubit>(() => UnitListCubit(
      measurementSelectionCubit: sl(), getAllUnits: sl<GetAllUnits>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<UnitSelectionCubit>(() => UnitSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<UnitDeleteCubit>(
    () => UnitDeleteCubit(
      unitFormManager: sl<UnitFormManager>(),
      unitDataBuilder: sl<IUnitDataBuilder>(),
      unitDataManager: sl<UnitDataManager>(),
      measurementSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditUnitCubit>(
    () => EditUnitCubit(
      unitDataBuilder: sl<IUnitDataBuilder>(),
      unitFormManager: sl<UnitFormManager>(),
      unitDataManager: sl<UnitDataManager>(),
      measurementSelectionCubit: sl(),
    ),
  );
}
