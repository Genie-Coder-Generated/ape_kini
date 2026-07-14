import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:review/review.dart';
import 'package:review/applications/managers/review_data_manager.dart';
import 'package:review/domain/entities/review_entity.dart';
import 'package:review/applications/data/models/review_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

import 'package:product/view_models/product_selection_cubit/product_selection_cubit.dart';

// Review save list item state
part 'save_review_list_state.dart';

// Start Review Save List Item Cubit from here
class SaveReviewListCubit extends Cubit<SaveReviewListState> {
  SaveReviewListCubit({
    required this.reviewDataManager,
    required this.shopSelectionCubit,
    required this.productSelectionCubit,
  }) : super(SaveReviewListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final ProductSelectionCubit productSelectionCubit;

  final ReviewDataManager reviewDataManager;

  Future<void> saveReviews({required List<ReviewEntity> reviews}) async {
    emit(ReviewListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? productId = productSelectionCubit.selectedProduct?.id;

    if (shopId == null ||
        shopId.isEmpty ||
        productId == null ||
        productId.isEmpty) {
      emit(ReviewSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var reviewEntity in reviews) {
      emit(ReviewSaving());

      final ReviewFormData reviewFormData = ReviewFormData(
        reviewEntity: reviewEntity,
        shopId: shopId,
        productId: productId,
      );

      reviewDataManager.saveReviewInfo(reviewFormData: reviewFormData);
    }

    emit(ReviewListSaved());
  }
}
