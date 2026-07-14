import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:product_review/constants/review_image_di_keys.dart';
import 'package:product_review/applications/managers/review_image_form_manager.dart';

void registerReviewImageFormFieldsGetItDI() {
  // 🎯 ReviewImage Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: ReviewImageDIKeys.imageUrlFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ReviewImageDIKeys.captionFieldCubit,
  );

  // 🛠 Managers
  // 📋 ReviewImage Form Manager
  sl.registerLazySingleton<ReviewImageFormManager>(
    () => ReviewImageFormManager(
      imageUrlFieldCubit: sl<ImageFieldCubit>(
          instanceName: ReviewImageDIKeys.imageUrlFieldCubit),
      captionFieldCubit:
          sl<TextFieldCubit>(instanceName: ReviewImageDIKeys.captionFieldCubit),
    ),
  );
}
