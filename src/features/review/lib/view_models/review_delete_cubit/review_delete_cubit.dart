import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:review/review.dart';
import 'package:review/applications/data/models/review_delete_data.dart';
import 'package:review/applications/managers/review_data_manager.dart';
import 'package:review/applications/data/builders/i_builder/i_review_data_builder.dart';
import 'package:review/applications/managers/review_form_manager.dart';
import 'package:review/domain/entities/review_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

import 'package:review/applications/managers/review_image_state_manager.dart';

part 'review_delete_state.dart';

class ReviewDeleteCubit extends Cubit<ReviewDeleteState> {
  ReviewDeleteCubit({
    required this.reviewFormManager,
    required this.reviewDataBuilder,
    required this.reviewDataManager,
    required this.reviewImageStateManager,
    required this.shopSelectionCubit,
    required this.productSelectionCubit,
  }) : super(const ReviewDeleteState());

  final ReviewFormManager reviewFormManager;
  final ReviewDataManager reviewDataManager;
  final IReviewDataBuilder reviewDataBuilder;

  final ReviewImageStateManager reviewImageStateManager;

  final ShopSelectionCubit shopSelectionCubit;

  final ProductSelectionCubit productSelectionCubit;

  List<ImageFieldCubit> get imagesFieldCubit => reviewFormManager.imagesCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteReviewFromForm({
    required String reviewId,
  }) async {
    await deleteReview(
      reviewId: reviewId,
      images: imagesFieldCubit
          .map((cubit) => cubit.state.imageUrl)
          .whereType<String>()
          .toList(),
      imagesCubit: imagesFieldCubit,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteReviewByEntity({
    required ReviewEntity reviewEntity,
  }) async {
    await deleteReview(
      reviewId: reviewEntity.id,
      images: reviewEntity.images,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteReview({
    required String? reviewId,
    List<String>? images,
    List<ImageFieldCubit>? imagesCubit,
  }) async {
    final ReviewDeleteData? deleteData = _buildReviewDeleteData(
      reviewId: reviewId,
    );

    if (deleteData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Missing required data identifiers.')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      await Future.wait([
        // 1. Erase Review document data
        reviewDataManager.deleteReviewInfo(
          reviewDeleteData: deleteData,
        ),

        // 2. Clean up Review Images

        reviewImageStateManager.deleteListImage(
          imgUrls: images,
          cubits: imagesCubit,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('ReviewDeleteCubit | deleteReview | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  ReviewDeleteData? _buildReviewDeleteData({
    required String? reviewId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? productId = productSelectionCubit.selectedProduct?.id;

    return reviewDataBuilder.buildDeleteData(
      reviewId: reviewId,
      shopId: shopId,
      productId: productId,
    );
  }
}
