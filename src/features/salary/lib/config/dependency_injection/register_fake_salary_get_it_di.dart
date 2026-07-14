import 'package:salary/view_models/save_salary_list_cubit/save_salary_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeSalaryGetItDI() {
  /// ----------------- Salary Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveSalaryListCubit(
        shopSelectionCubit: sl(),
        staffSelectionCubit: sl(),
        salaryDataManager: sl(),
      ));
}
