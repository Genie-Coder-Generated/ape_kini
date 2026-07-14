import 'package:payment_ref/view_models/save_payment_ref_list_cubit/save_payment_ref_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakePaymentRefGetItDI() {
  /// ----------------- PaymentRef Mock Data ------------------

  // View Models
  sl.registerFactory(() => SavePaymentRefListCubit(
        shopSelectionCubit: sl(),
        paymentRefDataManager: sl(),
      ));
}
