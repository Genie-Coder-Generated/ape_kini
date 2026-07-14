import 'package:rider/view_models/save_rider_list_cubit/save_rider_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeRiderGetItDI() {
  /// ----------------- Rider Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveRiderListCubit(
        riderDataManager: sl(),
      ));
}
