import 'package:commission_rule/view_models/save_commission_rule_list_cubit/save_commission_rule_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeCommissionRuleGetItDI() {
  /// ----------------- CommissionRule Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveCommissionRuleListCubit(
        commissionRuleDataManager: sl(),
      ));
}
