import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:review/domain/entities/review_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:review/constants/review_router_path_const.dart';

// Review selection state class
part 'review_selection_state.dart';

// Start Review Selection Cubit from here
class ReviewSelectionCubit extends Cubit<ReviewSelectionState>
    implements Disposable {
  ReviewSelectionCubit() : super(ReviewSelectInitial());

  void selectReview({required ReviewEntity reviewEntity}) {
    debugPrint('SelectReviewCubit | selectReview | ${reviewEntity.toString()}');
    emit(ReviewSelected(reviewEntity));
  }

  void unSelectReview() => emit(ReviewUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
