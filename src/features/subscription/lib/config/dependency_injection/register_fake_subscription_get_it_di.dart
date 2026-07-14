import 'package:subscription/view_models/save_subscription_list_cubit/save_subscription_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeSubscriptionGetItDI() {
  /// ----------------- Subscription Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveSubscriptionListCubit(
        shopSelectionCubit: sl(),
        subscriptionDataManager: sl(),
      ));
}
