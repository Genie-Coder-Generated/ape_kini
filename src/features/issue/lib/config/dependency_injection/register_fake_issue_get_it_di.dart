import 'package:issue/view_models/save_issue_list_cubit/save_issue_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeIssueGetItDI() {
  /// ----------------- Issue Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveIssueListCubit(
        issueDataManager: sl(),
      ));
}
