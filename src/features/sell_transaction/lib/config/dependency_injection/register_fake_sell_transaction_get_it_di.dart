import 'package:sell_transaction/view_models/save_sell_transaction_list_cubit/save_sell_transaction_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeSellTransactionGetItDI() {
  /// ----------------- SellTransaction Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveSellTransactionListCubit(
        shopSelectionCubit: sl(),
        branchSelectionCubit: sl(),
        sellTransactionDataManager: sl(),
      ));
}
