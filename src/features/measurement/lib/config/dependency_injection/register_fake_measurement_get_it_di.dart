import 'package:measurement/view_models/save_measurement_list_cubit/save_measurement_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeMeasurementGetItDI() {
  /// ----------------- Measurement Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveMeasurementListCubit(
        measurementDataManager: sl(),
      ));
}
