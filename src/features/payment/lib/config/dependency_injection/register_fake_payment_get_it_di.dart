import 'package:payment/view_models/save_payment_list_cubit/save_payment_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakePaymentGetItDI() {
  /// ----------------- Payment Mock Data ------------------

  // View Models
  sl.registerFactory(() => SavePaymentListCubit(
        paymentDataManager: sl(),
      ));
}
