import 'package:refund_transaction/view_models/save_refund_transaction_list_cubit/save_refund_transaction_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeRefundTransactionGetItDI() {
  /// ----------------- RefundTransaction Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveRefundTransactionListCubit(
        shopSelectionCubit: sl(),
        branchSelectionCubit: sl(),
        refundTransactionDataManager: sl(),
      ));
}
