import 'package:re_payment/view_models/save_re_payment_list_cubit/save_re_payment_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeRePaymentGetItDI() {
  /// ----------------- RePayment Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveRePaymentListCubit(
        shopSelectionCubit: sl(),
        customerSelectionCubit: sl(),
        rePaymentDataManager: sl(),
      ));
}
