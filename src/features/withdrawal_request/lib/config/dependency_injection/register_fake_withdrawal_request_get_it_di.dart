import 'package:withdrawal_request/view_models/save_withdrawal_request_list_cubit/save_withdrawal_request_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeWithdrawalRequestGetItDI() {
  /// ----------------- WithdrawalRequest Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveWithdrawalRequestListCubit(
        withdrawalRequestDataManager: sl(),
      ));
}
