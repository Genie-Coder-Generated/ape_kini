import 'package:batch_loss/view_models/save_batch_loss_list_cubit/save_batch_loss_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeBatchLossGetItDI() {
  /// ----------------- BatchLoss Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveBatchLossListCubit(
        shopSelectionCubit: sl(),
        branchSelectionCubit: sl(),
        batchLossDataManager: sl(),
      ));
}
