import 'package:product_review/data/enums/review_status.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:review/applications/data/builders/i_builder/i_review_data_builder.dart';
import 'package:review/applications/data/models/review_form_data.dart';
import 'package:review/applications/managers/review_data_manager.dart';
import 'package:review/applications/managers/review_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:review/applications/managers/review_image_state_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:review/review.dart';

part 'edit_review_state.dart';

class EditReviewCubit extends Cubit<EditReviewState> {
  EditReviewCubit({
    required this.reviewFormManager,
    required this.reviewDataManager,
    required this.reviewDataBuilder,
    required this.reviewImageStateManager,
    required this.shopSelectionCubit,
    required this.productSelectionCubit,
  }) : super(const EditReviewState());

  // ------- Field declarations -------
  final ReviewFormManager reviewFormManager;
  final ReviewDataManager reviewDataManager;
  final IReviewDataBuilder reviewDataBuilder;

  final ReviewImageStateManager reviewImageStateManager;

  final ShopSelectionCubit shopSelectionCubit;

  final ProductSelectionCubit productSelectionCubit;

  List<ImageFieldCubit> get imagesFieldCubit => reviewFormManager.imagesCubit;

  TextFieldCubit get titleFieldCubit => reviewFormManager.titleCubit;

  TextFieldCubit get helpfulCountFieldCubit =>
      reviewFormManager.helpfulCountCubit;

  TextFieldCubit get ratingFieldCubit => reviewFormManager.ratingCubit;

  TextFieldCubit get customerIdFieldCubit =>
      reviewFormManager.customerManager.idCubit;

  TextFieldCubit get customerNameFieldCubit =>
      reviewFormManager.customerManager.nameCubit;

  TextFieldCubit get customerImgUrlFieldCubit =>
      reviewFormManager.customerManager.imgUrlCubit;

  EnumOptionCubit<ReviewStatus> get reviewStatusNameFieldCubit =>
      reviewFormManager.reviewStatusManager.nameCubit;

  TextFieldCubit get commentFieldCubit => reviewFormManager.commentCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    reviewFormManager.clear();
    emit(const EditReviewState());
  }

  void initialize(ReviewEntity? review) {
    final bool isUpdate = review?.id != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? productId = productSelectionCubit.selectedProduct?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        reviewId: review?.id,
        shopId: shopId,
        productId: productId,
      ),
    );

    if (!isUpdate || review == null) return;

    titleFieldCubit.onChanged(review.title);

    helpfulCountFieldCubit.onChanged(review.helpfulCount.toString());

    ratingFieldCubit.onChanged(review.rating?.toFormattedString());

    customerIdFieldCubit.onChanged(review.customer?.id);

    customerNameFieldCubit.onChanged(review.customer?.name);

    customerImgUrlFieldCubit.onChanged(review.customer?.imgUrl);

    commentFieldCubit.onChanged(review.comment);
  }

  // -------- Submit Review Edit Form -------------
  void submitReviewForm({String? reviewId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        reviewFormManager.validate(isCreating: reviewId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Review Form validation failed')));
      return;
    }

    submit(reviewId: reviewId);
  }

  // ----- Save / Update the Review Entity -------
  Future<void> submit({String? reviewId}) async {
    final ReviewFormData? reviewFormData =
        _buildReviewFormData(reviewId: reviewId);

    if (reviewFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Review Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (reviewId == null) {
        reviewId = await reviewDataManager.saveReviewInfo(
            reviewFormData: reviewFormData);
      } else {
        await reviewDataManager.updateReviewInfo(
            reviewFormData: reviewFormData);
      }

      await reviewImageStateManager.uploadListImage(
        reviewId: reviewId,
        shopId: state.shopId,
        productId: state.productId,
        pickedFiles: reviewFormManager.imagesPickedFiles,
        cubits: imagesFieldCubit,
      );

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  ReviewFormData? _buildReviewFormData({String? reviewId}) {
    final ReviewEntity? reviewEntity = reviewFormManager.getReviewEntity(
      reviewId: reviewId ?? state.reviewId,
    );

    return reviewDataBuilder.buildFormData(
      reviewEntity: reviewEntity,
      shopId: state.shopId,
      productId: state.productId,
    );
  }
}
