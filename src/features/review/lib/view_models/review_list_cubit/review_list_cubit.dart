import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:review/domain/entities/review_entity.dart';
import 'package:review/applications/data/models/review_list_query.dart';
import 'package:review/review.dart';

// ----- Review List Cubit state ------
part 'review_list_state.dart';

// Review List Cubit
class ReviewListCubit extends Cubit<ReviewListState> {
  ReviewListCubit(
      {required this.shopSelectionCubit,
      required this.productSelectionCubit,
      required this.getStreamAllReviews})
      : super(ReviewListInitial());

  final GetStreamAllReviews getStreamAllReviews;

  final ShopSelectionCubit shopSelectionCubit;

  final ProductSelectionCubit productSelectionCubit;

  // -------- Load Stream Review List --------
  void loadAllReviews() {
    String? shopId = getShopId();
    String? productId = getProductId();
    debugPrint('ReviewCubit | loadAllReviews | ');
    getStreamAllReviews.loadStreamData(
      params: ReviewListQuery(
        shopId: shopId,
        productId: productId,
      ),
      onLoading: () => emit(ReviewListLoading()),
      onEmpty: () => emit(ReviewListEmpty()),
      onSuccess: (reviewList) => emit(ReviewListLoaded(reviewList: reviewList)),
      onFailed: (message) => emit(ReviewListLoadingFailed(message: message)),
    );
  }

  // Uses Selection Cubit to get Selected ID

  String? getShopId() {
    if (shopSelectionCubit.state is ShopSelected) {
      return (shopSelectionCubit.state as ShopSelected).shopEntity.id;
    }
    return null;
  }

  String? getProductId() {
    if (productSelectionCubit.state is ProductSelected) {
      return (productSelectionCubit.state as ProductSelected).productEntity.id;
    }
    return null;
  }
}
