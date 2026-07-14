part of 'review_list_cubit.dart';

abstract class ReviewListState extends Equatable {
  const ReviewListState();
}

class ReviewListInitial extends ReviewListState {
  @override
  List<Object> get props => [];
}

class ReviewListLoading extends ReviewListState {
  @override
  List<Object?> get props => [];
}

class ReviewListEmpty extends ReviewListState {
  @override
  List<Object> get props => [];
}

class ReviewListLoaded extends ReviewListState {
  final List<ReviewEntity> reviewList;

  const ReviewListLoaded({required this.reviewList});

  @override
  List<Object> get props => [reviewList];
}

class ReviewListLoadingFailed extends ReviewListState {
  final String message;

  const ReviewListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
