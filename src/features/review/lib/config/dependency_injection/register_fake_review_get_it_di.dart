import 'package:review/view_models/save_review_list_cubit/save_review_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeReviewGetItDI() {
  /// ----------------- Review Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveReviewListCubit(
        shopSelectionCubit: sl(),
        productSelectionCubit: sl(),
        reviewDataManager: sl(),
      ));
}
