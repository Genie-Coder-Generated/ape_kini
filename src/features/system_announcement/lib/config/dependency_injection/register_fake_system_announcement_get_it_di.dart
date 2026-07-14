import 'package:system_announcement/view_models/save_system_announcement_list_cubit/save_system_announcement_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeSystemAnnouncementGetItDI() {
  /// ----------------- SystemAnnouncement Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveSystemAnnouncementListCubit(
        systemAnnouncementDataManager: sl(),
      ));
}
