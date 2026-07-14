import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:product_review/constants/review_helpful_di_keys.dart';
import 'package:product_review/applications/managers/review_helpful_form_manager.dart';

void registerReviewHelpfulFormFieldsGetItDI() {
  // 🎯 ReviewHelpful Form Field Cubits

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: ReviewHelpfulDIKeys.isHelpfulSwitchCubit,
  );

  // 🛠 Managers
  // 📋 ReviewHelpful Form Manager
  sl.registerLazySingleton<ReviewHelpfulFormManager>(
    () => ReviewHelpfulFormManager(
      isHelpfulSwitchCubit: sl<SwitchCubit>(
          instanceName: ReviewHelpfulDIKeys.isHelpfulSwitchCubit),
    ),
  );
}
