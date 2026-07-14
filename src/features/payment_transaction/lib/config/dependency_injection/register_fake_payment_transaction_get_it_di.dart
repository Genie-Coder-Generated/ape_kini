import 'package:payment_transaction/view_models/save_payment_transaction_list_cubit/save_payment_transaction_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakePaymentTransactionGetItDI() {
  /// ----------------- PaymentTransaction Mock Data ------------------

  // View Models
  sl.registerFactory(() => SavePaymentTransactionListCubit(
        paymentSelectionCubit: sl(),
        paymentTransactionDataManager: sl(),
      ));
}
