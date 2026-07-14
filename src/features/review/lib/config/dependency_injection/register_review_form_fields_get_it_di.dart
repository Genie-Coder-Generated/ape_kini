import 'package:product_review/data/enums/review_status.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:review/constants/review_di_keys.dart';
import 'package:review/applications/managers/review_form_manager.dart';

void registerReviewFormFieldsGetItDI() {
  // 🎯 Review Form Field Cubits

  sl.registerFactory<List<ImageFieldCubit>>(
    () => <ImageFieldCubit>[],
    instanceName: ReviewDIKeys.imagesFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ReviewDIKeys.titleFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ReviewDIKeys.helpfulCountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ReviewDIKeys.ratingFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<ReviewStatus>>(
    () => EnumOptionCubit<ReviewStatus>(),
    instanceName: ReviewDIKeys.reviewStatusFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ReviewDIKeys.commentFieldCubit,
  );

  // 🛠 Managers
  // 📋 Review Form Manager
  sl.registerLazySingleton<ReviewFormManager>(
    () => ReviewFormManager(
      imagesFieldCubit: sl<List<ImageFieldCubit>>(
          instanceName: ReviewDIKeys.imagesFieldCubit),
      titleFieldCubit:
          sl<TextFieldCubit>(instanceName: ReviewDIKeys.titleFieldCubit),
      helpfulCountFieldCubit:
          sl<TextFieldCubit>(instanceName: ReviewDIKeys.helpfulCountFieldCubit),
      ratingFieldCubit:
          sl<TextFieldCubit>(instanceName: ReviewDIKeys.ratingFieldCubit),
      reviewStatusFieldCubit: sl<EnumOptionCubit<ReviewStatus>>(
        instanceName: ReviewDIKeys.reviewStatusFieldCubit,
      ),
      commentFieldCubit:
          sl<TextFieldCubit>(instanceName: ReviewDIKeys.commentFieldCubit),
    ),
  );
}
