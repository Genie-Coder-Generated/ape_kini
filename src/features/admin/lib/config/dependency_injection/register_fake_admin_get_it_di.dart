import 'package:admin/view_models/save_admin_list_cubit/save_admin_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeAdminGetItDI() {
  /// ----------------- Admin Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveAdminListCubit(
        adminDataManager: sl(),
      ));
}
