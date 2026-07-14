import 'package:support_ticket/view_models/save_support_ticket_list_cubit/save_support_ticket_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeSupportTicketGetItDI() {
  /// ----------------- SupportTicket Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveSupportTicketListCubit(
        supportTicketDataManager: sl(),
      ));
}
