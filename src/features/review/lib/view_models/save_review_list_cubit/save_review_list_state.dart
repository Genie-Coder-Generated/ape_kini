part of 'save_review_list_cubit.dart';

abstract class SaveReviewListState extends Equatable {
  const SaveReviewListState();
}

class SaveReviewListInitial extends SaveReviewListState {
  @override
  List<Object> get props => [];
}

class ReviewSaving extends SaveReviewListState {
  @override
  List<Object?> get props => [];
}

class ReviewSaved extends SaveReviewListState {
  final String? reviewId;

  const ReviewSaved({this.reviewId});
  @override
  List<Object?> get props => [reviewId];
}

class ReviewListSaving extends SaveReviewListState {
  @override
  List<Object?> get props => [];
}

class ReviewListSaved extends SaveReviewListState {
  @override
  List<Object?> get props => [];
}

class ReviewSavingFailed extends SaveReviewListState {
  final String message;

  const ReviewSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class ReviewSubmissionFailed extends SaveReviewListState {
  final String message;

  const ReviewSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
