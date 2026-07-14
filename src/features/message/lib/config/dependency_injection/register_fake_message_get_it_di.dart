import 'package:message/view_models/save_message_list_cubit/save_message_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeMessageGetItDI() {
  /// ----------------- Message Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveMessageListCubit(
        chatSelectionCubit: sl(),
        messageDataManager: sl(),
      ));
}
