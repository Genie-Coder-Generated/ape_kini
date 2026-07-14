import 'package:chat/view_models/save_chat_list_cubit/save_chat_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeChatGetItDI() {
  /// ----------------- Chat Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveChatListCubit(
        chatDataManager: sl(),
      ));
}
