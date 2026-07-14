import 'package:branch/view_models/save_branch_list_cubit/save_branch_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeBranchGetItDI() {
  /// ----------------- Branch Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveBranchListCubit(
        shopSelectionCubit: sl(),
        branchDataManager: sl(),
      ));
}
