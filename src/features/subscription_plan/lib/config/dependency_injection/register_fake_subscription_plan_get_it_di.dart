import 'package:subscription_plan/view_models/save_subscription_plan_list_cubit/save_subscription_plan_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeSubscriptionPlanGetItDI() {
  /// ----------------- SubscriptionPlan Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveSubscriptionPlanListCubit(
        subscriptionPlanDataManager: sl(),
      ));
}
