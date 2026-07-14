// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_shift_get_it_di.dart';
import 'register_shift_form_fields_get_it_di.dart';

import 'register_shift_get_it_di_fire_store_data_source.dart';

import 'package:shift/shift.dart';
import 'package:shift/constants/shift_di_keys.dart';

import 'package:shift/applications/data/builders/i_builder/i_shift_data_builder.dart';
import 'package:shift/applications/data/builders/shift_data_builder.dart';

import 'package:shift/applications/managers/shift_data_manager.dart';
import 'package:shift/applications/managers/shift_form_manager.dart';

import 'package:shift/domain/usecases/save_shift.dart';
import 'package:shift/domain/usecases/update_shift.dart';
import 'package:shift/domain/usecases/delete_shift.dart';

import 'package:shift/domain/usecases/get_stream_all_shifts.dart';

import 'package:shift/view_models/shift_list_cubit/shift_list_cubit.dart';
import 'package:shift/view_models/shift_selection_cubit/shift_selection_cubit.dart';
import 'package:shift/view_models/edit_shift_cubit/edit_shift_cubit.dart';
import 'package:shift/view_models/shift_delete_cubit/shift_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:shift/config/dependency_injection/register_shift_break_form_fields_get_it_di.dart';
import 'package:shift/config/dependency_injection/register_shift_form_fields_get_it_di.dart';

void registerShiftGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Shift Dependency Injection ----------------

  // 🗄 Data Sources

  registerShiftGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveShift>(() => SaveShift(sl()));
  sl.registerLazySingleton<UpdateShift>(() => UpdateShift(sl()));
  sl.registerLazySingleton<DeleteShift>(() => DeleteShift(sl()));

  sl.registerLazySingleton<GetStreamAllShifts>(() => GetStreamAllShifts(sl()));

  // 🎯 Form Fields & Manager register
  registerShiftBreakFormFieldsGetItDI();
  registerShiftFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<ShiftDataManager>(
    () => ShiftDataManager(
      saveShift: sl<SaveShift>(),
      updateShift: sl<UpdateShift>(),
      deleteShift: sl<DeleteShift>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IShiftDataBuilder>(() => ShiftDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeShiftGetItDI();

  // 📡 View Models

  sl.registerFactory<ShiftListCubit>(() => ShiftListCubit(
      riderSelectionCubit: sl(), getStreamAllShifts: sl<GetStreamAllShifts>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<ShiftSelectionCubit>(() => ShiftSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<ShiftDeleteCubit>(
    () => ShiftDeleteCubit(
      shiftFormManager: sl<ShiftFormManager>(),
      shiftDataBuilder: sl<IShiftDataBuilder>(),
      shiftDataManager: sl<ShiftDataManager>(),
      riderSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditShiftCubit>(
    () => EditShiftCubit(
      shiftDataBuilder: sl<IShiftDataBuilder>(),
      shiftFormManager: sl<ShiftFormManager>(),
      shiftDataManager: sl<ShiftDataManager>(),
      riderSelectionCubit: sl(),
    ),
  );
}
