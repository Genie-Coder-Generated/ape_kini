import 'package:attendance/data/enums/attendance_status.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:attendance/constants/attendance_di_keys.dart';
import 'package:attendance/applications/managers/attendance_form_manager.dart';

void registerAttendanceFormFieldsGetItDI() {
  // 🎯 Attendance Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: AttendanceDIKeys.workingHoursFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<AttendanceStatus>>(
    () => EnumOptionCubit<AttendanceStatus>(),
    instanceName: AttendanceDIKeys.attendanceStatusFieldCubit,
  );

  // 🛠 Managers
  // 📋 Attendance Form Manager
  sl.registerLazySingleton<AttendanceFormManager>(
    () => AttendanceFormManager(
      workingHoursFieldCubit: sl<TextFieldCubit>(
          instanceName: AttendanceDIKeys.workingHoursFieldCubit),
      attendanceStatusFieldCubit: sl<EnumOptionCubit<AttendanceStatus>>(
        instanceName: AttendanceDIKeys.attendanceStatusFieldCubit,
      ),
    ),
  );
}
