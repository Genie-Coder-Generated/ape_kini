import 'package:notification/view_models/save_notification_list_cubit/save_notification_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeNotificationGetItDI() {
  /// ----------------- Notification Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveNotificationListCubit(
        notificationDataManager: sl(),
      ));
}
