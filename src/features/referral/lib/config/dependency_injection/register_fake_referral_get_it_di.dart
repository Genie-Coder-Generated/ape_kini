import 'package:referral/view_models/save_referral_list_cubit/save_referral_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeReferralGetItDI() {
  /// ----------------- Referral Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveReferralListCubit(
        referralDataManager: sl(),
      ));
}
