// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_review_get_it_di.dart';
import 'register_review_form_fields_get_it_di.dart';

import 'register_review_get_it_di_fire_store_data_source.dart';

import 'package:review/review.dart';
import 'package:review/constants/review_di_keys.dart';

import 'package:review/applications/data/builders/i_builder/i_review_data_builder.dart';
import 'package:review/applications/data/builders/review_data_builder.dart';

import 'package:review/applications/managers/review_data_manager.dart';
import 'package:review/applications/managers/review_form_manager.dart';

import 'package:review/domain/usecases/save_review.dart';
import 'package:review/domain/usecases/update_review.dart';
import 'package:review/domain/usecases/delete_review.dart';

import 'package:review/domain/usecases/get_stream_all_reviews.dart';

import 'package:review/view_models/review_list_cubit/review_list_cubit.dart';
import 'package:review/view_models/review_selection_cubit/review_selection_cubit.dart';
import 'package:review/view_models/edit_review_cubit/edit_review_cubit.dart';
import 'package:review/view_models/review_delete_cubit/review_delete_cubit.dart';

import 'package:review/domain/usecases/upload_review_image.dart';
import 'package:review/domain/usecases/delete_review_image.dart';
import 'package:review/applications/managers/review_image_manager.dart';
import 'package:review/applications/managers/review_image_state_manager.dart';
import 'package:review/domain/repositories/i_repositories/i_review_image_repository.dart';

import 'package:review/data/data_sources/fire_storage_data_sources/i_data_sources/i_review_image_service.dart';
import 'package:review/data/data_sources/fire_storage_data_sources/review_image_service_fire_storage_data_source_impl.dart';
import 'package:review/domain/repositories/review_image_repository_fire_storage_data_source_impl.dart';

// Form Fields & Manager imports
import 'package:review/config/dependency_injection/register_review_form_fields_get_it_di.dart';

void registerReviewGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Review Dependency Injection ----------------

  // 🗄 Data Sources

  registerReviewGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveReview>(() => SaveReview(sl()));
  sl.registerLazySingleton<UpdateReview>(() => UpdateReview(sl()));
  sl.registerLazySingleton<DeleteReview>(() => DeleteReview(sl()));

  sl.registerLazySingleton<GetStreamAllReviews>(
      () => GetStreamAllReviews(sl()));

  // 🖼 Image Use Cases
  sl.registerLazySingleton<UploadReviewImage>(() => UploadReviewImage(sl()));
  sl.registerLazySingleton<DeleteReviewImage>(() => DeleteReviewImage(sl()));

  // 🎯 Form Fields & Manager register
  registerReviewFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<ReviewDataManager>(
    () => ReviewDataManager(
      saveReview: sl<SaveReview>(),
      updateReview: sl<UpdateReview>(),
      deleteReview: sl<DeleteReview>(),
    ),
  );

  // 🖼 Image Manager
  sl.registerLazySingleton<ReviewImageManager>(
    () => ReviewImageManager(
      uploadReviewImage: sl<UploadReviewImage>(),
      deleteReviewImage: sl<DeleteReviewImage>(),
    ),
  );

  sl.registerFactory<ReviewImageStateManager>(
    () => ReviewImageStateManager(
      reviewDataBuilder: sl<IReviewDataBuilder>(),
      reviewImageManager: sl<ReviewImageManager>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IReviewDataBuilder>(() => ReviewDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeReviewGetItDI();

  // 📡 View Models

  sl.registerFactory<ReviewListCubit>(() => ReviewListCubit(
      shopSelectionCubit: sl(),
      productSelectionCubit: sl(),
      getStreamAllReviews: sl<GetStreamAllReviews>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<ReviewSelectionCubit>(() => ReviewSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<ReviewDeleteCubit>(
    () => ReviewDeleteCubit(
      reviewFormManager: sl<ReviewFormManager>(),
      reviewDataBuilder: sl<IReviewDataBuilder>(),
      reviewDataManager: sl<ReviewDataManager>(),
      reviewImageStateManager: sl<ReviewImageStateManager>(),
      shopSelectionCubit: sl(),
      productSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditReviewCubit>(
    () => EditReviewCubit(
      reviewDataBuilder: sl<IReviewDataBuilder>(),
      reviewFormManager: sl<ReviewFormManager>(),
      reviewDataManager: sl<ReviewDataManager>(),
      reviewImageStateManager: sl<ReviewImageStateManager>(),
      shopSelectionCubit: sl(),
      productSelectionCubit: sl(),
    ),
  );
}
