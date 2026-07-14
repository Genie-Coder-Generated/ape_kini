import 'package:batch/view_models/save_batch_list_cubit/save_batch_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeBatchGetItDI() {
  /// ----------------- Batch Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveBatchListCubit(
        shopSelectionCubit: sl(),
        productSelectionCubit: sl(),
        batchDataManager: sl(),
      ));
}
